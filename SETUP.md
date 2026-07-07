# 🚀 Guía de Instalación - Agent Recruiter

## Tiempo estimado: 25 minutos

---

## Fase 1: Prerequisitos (5 minutos)

### 1.1 Instalar Docker Desktop

**Windows/Mac:**
- Descargar de: https://www.docker.com/products/docker-desktop
- Instalar y reiniciar tu computadora
- Verificar instalación:
  ```bash
  docker --version
  docker-compose --version
  ```

**Linux:**
```bash
sudo apt-get update
sudo apt-get install docker.io docker-compose
```

### 1.2 Obtener API Keys

**Claude API (Anthropic) - REQUERIDO:**
1. Ir a: https://console.anthropic.com/
2. Crear cuenta o iniciar sesión
3. Ir a "API Keys"
4. Click en "Create Key"
5. Copiar la key (empieza con `sk-ant-api03-`)
6. **Costo:** ~$3-5 USD/mes (Claude Haiku es muy económico)

**Adzuna API - REQUERIDO:**
1. Ir a: https://developer.adzuna.com/
2. Crear cuenta gratuita
3. Click en "Create New App"
4. Copiar "Application ID" y "Application Key"
5. **Costo:** Gratis (hasta 250 requests/día)

---

## Fase 2: Instalación (3 minutos)

### 2.1 Clonar el repositorio

```bash
git clone https://github.com/[usuario]/agent-recruiter.git
cd agent-recruiter
```

### 2.2 Configurar variables de entorno

```bash
# Copiar template
cp .env.example .env

# Editar con tu editor favorito
nano .env
# o
code .env
# o
vim .env
```

**Completar con tus datos:**
```env
# Usuario y contraseña para acceder a N8N
N8N_BASIC_AUTH_USER=tu.email@gmail.com
N8N_BASIC_AUTH_PASSWORD=UnPasswordSeguro123!

# API Keys (las que obtuviste en Fase 1)
CLAUDE_API_KEY=sk-ant-api03-tu_key_aqui
ADZUNA_APP_ID=tu_app_id
ADZUNA_APP_KEY=tu_app_key

# Zona horaria (cambia según tu ubicación)
# Ejemplos: America/New_York, Europe/London, America/Mexico_City, America/Sao_Paulo
# Lista completa: https://en.wikipedia.org/wiki/List_of_tz_database_time_zones
TIMEZONE=America/Santiago
```

### 2.3 Levantar N8N

```bash
docker-compose up -d
```

**Esperar ~30 segundos** para que N8N inicie completamente.

**Verificar que está corriendo:**
```bash
docker ps
# Deberías ver un contenedor llamado "n8n"
```

---

## Fase 3: Acceder e Importar Workflow (2 minutos)

### 3.1 Acceder a N8N

1. Abrir navegador
2. Ir a: **http://localhost:5678**
3. **Login** con las credenciales de tu `.env`:
   - Email: el que pusiste en `N8N_BASIC_AUTH_USER`
   - Password: el que pusiste en `N8N_BASIC_AUTH_PASSWORD`

### 3.2 Importar el workflow

1. En N8N, click en **"Workflows"** (menú izquierdo)
2. Click en **"+" (Add Workflow)**
3. Click en **"Import from File"**
4. Seleccionar: `workflow/Agent Job Search.json`
5. Click en **"Import"**

✅ El workflow completo se importará con todos los nodos configurados.

---

## Fase 4: Personalización (10 minutos) ⭐ MÁS IMPORTANTE

### 4.1 Personalizar tu Perfil Profesional

Este es el paso MÁS CRÍTICO. Aquí defines qué tipo de ofertas quieres recibir.

**Paso a paso:**

1. **Abrir el nodo correcto:**
   - En el workflow de N8N, busca el nodo llamado **"Preparar Request Claude1"**
   - Haz **doble clic** en el nodo para abrirlo

2. **Ver el ejemplo de Félix:**
   - Abre el archivo `examples/perfil_felix_ejemplo.txt`
   - Este es un perfil REAL completo como referencia

3. **Editar el prompt:**
   - En el nodo de N8N, verás un código JavaScript con el prompt
   - Busca la sección que dice:

```javascript
const prompt = `Evalúa este empleo para el candidato:

CANDIDATO: Félix Ignacio Gómez Aliaga
- 22 años experiencia TI, sector financiero/bancario
...
```

4. **Reemplazar con tu información:**
   - Usa el ejemplo de Félix como guía
   - Reemplaza con tu información real
   - **No dejes el perfil de Félix** o recibirás ofertas para roles de Data Manager/GCP

5. **Click en "Save"** para guardar los cambios

### 4.2 Personalizar Búsquedas Adzuna

1. **Abrir nodo "Configurar Adzuna"**
2. **Ver el ejemplo de Félix** en `examples/perfil_felix_ejemplo.txt`
3. **Editar el código JavaScript:**

```javascript
// Países disponibles: us, gb, au, ca, de, fr, nl, etc.
// Ejemplo de Félix: gb (UK), us (US)
// Tú puedes buscar en los países que quieras

return [
  { json: { 
    country: 'us',  // Cambiar por tu país objetivo
    what: 'senior react developer',  // TU rol + tecnologías
    what_exclude: 'junior intern entry-level'  // Lo que NO quieres
  }},
  { json: { 
    country: 'gb',  // Puedes agregar más países
    what: 'senior react developer',
    what_exclude: 'junior intern'
  }}
];
```

4. **Click en "Save"**

### 4.3 Personalizar Búsquedas GetOnBoard (solo LATAM)

**Solo si buscas trabajo en Chile, México, Colombia o Argentina.**

1. **Abrir nodo "Configurar GetOnBoard"**
2. **Ver ejemplo de Félix** (usaba: operations-management, innovation-agile)
3. **Editar categorías según tu área**
4. **Click en "Save"**

**Si NO buscas en LATAM:** Puedes desactivar o eliminar este nodo.

### 4.4 Ajustar Horario de Ejecución

1. **Abrir nodo "9AM Chile Lun-Vie1"**
2. **Editar la expresión cron** según tu zona horaria
3. **Ayuda:** https://crontab.guru/
4. **Click en "Save"**

---

## Fase 5: Prueba Manual (5 minutos)

### 5.1 Ejecutar el workflow manualmente

1. En N8N, con el workflow abierto
2. Click en **"Execute Workflow"** (botón con ícono de play)
3. **Esperar 2-3 minutos** mientras busca y evalúa ofertas

### 5.2 Verificar resultados

**En la terminal:**
```bash
ls -lh shared/
```

**Deberías ver 3 archivos:**
- `jobs_encontrados.json` - Base de datos de ofertas
- `jobs_encontrados.html` - Dashboard visual
- `debug_scores.jsonl` - Log de evaluaciones

### 5.3 Abrir el dashboard

```bash
# Mac
open shared/jobs_encontrados.html

# Linux
xdg-open shared/jobs_encontrados.html

# Windows
start shared/jobs_encontrados.html
```

---

## Fase 6: Activación Automática (1 minuto)

1. En N8N, toggle **"Active"** (esquina superior derecha)
2. **¡Listo!** El workflow correrá automáticamente según tu horario

---

## ✅ Checklist Final

- [ ] Docker instalado y corriendo
- [ ] API keys configuradas en .env
- [ ] N8N corriendo en http://localhost:5678
- [ ] Workflow importado
- [ ] Perfil personalizado (NO dejar el de Félix)
- [ ] Búsquedas Adzuna personalizadas
- [ ] Horario ajustado a tu zona horaria
- [ ] Ejecución manual exitosa
- [ ] Dashboard HTML funciona
- [ ] Workflow activado

---

## 🎉 ¡Felicitaciones!

Has configurado exitosamente tu Agent Recruiter. Ahora trabajará 24/7 buscando ofertas relevantes para ti.

**Próximos pasos:**
- Revisa el dashboard HTML cada día
- Ajusta los criterios si es necesario
- Si tienes problemas, consulta [TROUBLESHOOTING.md](TROUBLESHOOTING.md)

---

## 📊 Comandos Útiles

```bash
# Ver estado de N8N
docker ps

# Ver logs en tiempo real
docker-compose logs -f

# Reiniciar N8N
docker-compose restart

# Detener N8N
docker-compose down

# Levantar N8N
docker-compose up -d

# Ver archivos de resultados
ls -lh shared/

# Abrir dashboard
open shared/jobs_encontrados.html
```

---

**¿Problemas?** Ver [TROUBLESHOOTING.md](TROUBLESHOOTING.md)
