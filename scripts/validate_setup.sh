#!/bin/bash
echo "🔍 Validando configuración de Agent Recruiter..."
echo ""

# Verificar Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker no está instalado"
    echo "   Instalar desde: https://www.docker.com/products/docker-desktop"
    exit 1
else
    echo "✅ Docker instalado"
fi

# Verificar archivo .env
if [ -f .env ]; then
    echo "✅ Archivo .env existe"

    # Verificar Claude API key
    if grep -q "CLAUDE_API_KEY=sk-ant-" .env; then
        echo "✅ Claude API key configurada"
    else
        echo "⚠️  Claude API key no configurada o formato incorrecto"
    fi

    # Verificar credenciales Adzuna
    if grep -q "ADZUNA_APP_ID=.\+" .env && grep -q "ADZUNA_APP_KEY=.\+" .env; then
        echo "✅ Credenciales Adzuna configuradas"
    else
        echo "⚠️  Credenciales Adzuna faltantes"
    fi
else
    echo "❌ Archivo .env no encontrado"
    echo "   Ejecuta: cp .env.example .env"
    echo "   Luego edita .env con tus API keys"
    exit 1
fi

# Verificar N8N corriendo
if curl -s http://localhost:5678/healthz > /dev/null 2>&1; then
    echo "✅ N8N está corriendo"
else
    echo "⚠️  N8N no responde en puerto 5678"
    echo "   Ejecuta: docker-compose up -d"
fi

# Verificar directorio shared
if [ -d "./shared" ]; then
    echo "✅ Directorio shared existe"
else
    echo "⚠️  Directorio shared no existe"
    mkdir -p ./shared
    echo "   Creado directorio shared/"
fi

echo ""
echo "📊 Validación de configuración completa!"
echo ""
echo "Próximos pasos:"
echo "1. Levantar N8N: docker-compose up -d"
echo "2. Abrir http://localhost:5678"
echo "3. Importar workflow/Agent Job Search.json"
echo "4. Personalizar tu perfil (ver examples/perfil_felix_ejemplo.txt)"
