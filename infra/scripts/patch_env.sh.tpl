#!/bin/bash
# Script generado por Terraform — agrega variables del recruiter al docker-compose de n8n
# Se ejecuta via gcloud ssh desde local (local-exec)

set -euo pipefail

echo "=== Aplicando patch recruiter en VM: ${vm_name} ==="

gcloud compute ssh ${vm_name} \
  --zone=${gcp_zone} \
  --project=${gcp_project_id} \
  --command='
set -euo pipefail

COMPOSE="/opt/marketing-agent/docker-compose.yml"

patch_var() {
  local key="$1"
  local value="$2"
  local anchor="$3"  # linea despues de la cual insertar si no existe

  if grep -q "^      - $key=" "$COMPOSE"; then
    # Actualizar valor existente
    sed -i "s|      - $key=.*|      - $key=$value|" "$COMPOSE"
    echo "  [OK] $key actualizado"
  else
    # Insertar despues del anchor
    sed -i "/      - $anchor/a\\      - $key=$value" "$COMPOSE"
    echo "  [OK] $key agregado"
  fi
}

echo "--- Editando $COMPOSE ---"
patch_var "ADZUNA_APP_ID"     "${adzuna_app_id}"     "CLAUDE_API_KEY"
patch_var "ADZUNA_APP_KEY"    "${adzuna_app_key}"    "ADZUNA_APP_ID"
patch_var "CALLMEBOT_API_KEY" "${callmebot_api_key}" "ADZUNA_APP_KEY"

echo "--- Reiniciando n8n ---"
cd /opt/marketing-agent
docker-compose restart n8n

echo "--- Verificando variables ---"
sleep 5
docker exec n8n env | grep -E "ADZUNA|CALLMEBOT" && echo "[OK] Variables confirmadas en contenedor"

echo "=== Patch recruiter completado ==="
'
