#!/bin/bash
set -euo pipefail

# ============================================================
# RECRUITER AGENT — STARTUP SCRIPT
# Se ejecuta automáticamente al crear la VM
# ============================================================

LOG_FILE="/var/log/recruiter-agent-setup.log"
exec > >(tee -a "$LOG_FILE") 2>&1

echo "=========================================="
echo "  Recruiter Agent — Setup iniciando..."
echo "  $(date)"
echo "=========================================="

# ============================================================
# 1. SWAP (si la máquina es e2-micro con poca RAM)
# ============================================================

MACHINE="${machine_type}"
if [[ "$MACHINE" == "e2-micro" ]] || [[ "$MACHINE" == "f1-micro" ]]; then
  echo "[1/6] Configurando swap de 2 GB (máquina pequeña detectada)..."
  if [ ! -f /swapfile ]; then
    fallocate -l 2G /swapfile
    chmod 600 /swapfile
    mkswap /swapfile
    swapon /swapfile
    echo '/swapfile none swap sw 0 0' >> /etc/fstab
    echo "Swap configurado exitosamente"
  else
    echo "Swap ya existe, saltando..."
  fi
else
  echo "[1/6] Máquina con suficiente RAM ($MACHINE), swap no necesario"
fi

# ============================================================
# 2. INSTALAR DOCKER
# ============================================================

echo "[2/6] Instalando Docker..."
if ! command -v docker &> /dev/null; then
  curl -fsSL https://get.docker.com | sh
  usermod -aG docker $(whoami) || true
  for user in $(ls /home/); do
    usermod -aG docker "$user" 2>/dev/null || true
  done
  systemctl enable docker
  systemctl start docker
  echo "Docker instalado exitosamente"
else
  echo "Docker ya está instalado"
fi

# ============================================================
# 3. INSTALAR DOCKER COMPOSE
# ============================================================

echo "[3/6] Configurando Docker Compose (plugin v2)..."
if ! command -v docker-compose &> /dev/null; then
  ln -sf /usr/lib/docker/cli-plugins/docker-compose /usr/local/bin/docker-compose
  echo "Symlink docker-compose creado (plugin v2)"
else
  echo "Docker Compose ya está disponible"
fi

# ============================================================
# 4. CREAR DIRECTORIO DEL PROYECTO
# ============================================================

echo "[4/6] Creando estructura del proyecto..."
mkdir -p /opt/recruiter-agent/shared
cd /opt/recruiter-agent

# ============================================================
# 5. CREAR DOCKER-COMPOSE.YML
# ============================================================

echo "[5/6] Generando docker-compose.yml..."

cat > /opt/recruiter-agent/docker-compose.yml <<'COMPOSE_EOF'
version: '3.8'

services:
  n8n:
    image: n8nio/n8n:latest
    container_name: n8n
    restart: always
    ports:
      - "5678:5678"
    environment:
      - N8N_BASIC_AUTH_ACTIVE=true
      - N8N_BASIC_AUTH_USER=${n8n_user}
      - N8N_BASIC_AUTH_PASSWORD=${n8n_password}
      - GENERIC_TIMEZONE=America/Santiago
      - TZ=America/Santiago
      - N8N_SECURE_COOKIE=false
      - N8N_DIAGNOSTICS_ENABLED=false
      - NODE_FUNCTION_ALLOW_BUILTIN=*
      - NODE_FUNCTION_ALLOW_EXTERNAL=*
      - CLAUDE_API_KEY=${claude_api_key}
      - ADZUNA_APP_ID=${adzuna_app_id}
      - ADZUNA_APP_KEY=${adzuna_app_key}
      - CALLMEBOT_API_KEY=${callmebot_api_key}
    volumes:
      - n8n_data:/home/node/.n8n
      - /opt/recruiter-agent/shared:/data/shared
    networks:
      - agent-network
    healthcheck:
      test: ["CMD", "wget", "--spider", "-q", "http://localhost:5678/healthz"]
      interval: 30s
      timeout: 10s
      retries: 3

volumes:
  n8n_data:

networks:
  agent-network:
    driver: bridge
COMPOSE_EOF

echo "docker-compose.yml creado"

# ============================================================
# 6. LEVANTAR SERVICIOS
# ============================================================

echo "[6/6] Levantando n8n..."
cd /opt/recruiter-agent
docker-compose pull
docker-compose up -d

echo "Esperando que n8n arranque..."
sleep 30

echo ""
echo "=========================================="
echo "  SETUP COMPLETO"
echo "  $(date)"
echo "=========================================="
echo ""
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
echo ""
echo "n8n: http://$(curl -s ifconfig.me):5678"
echo ""
echo "Credenciales n8n:"
echo "  User: ${n8n_user}"
echo "  Pass: [configurado]"
echo ""
echo "Para ver este log:"
echo "  cat /var/log/recruiter-agent-setup.log"
echo "=========================================="
