# 🔧 Solución de Problemas

Problemas comunes y sus soluciones.

---

## N8N no es accesible

**Síntoma:** No puedo acceder a http://localhost:5678

**Soluciones:**

1. **Verificar que N8N está corriendo:**
   ```bash
   docker ps
   ```
   Si no ves el contenedor "n8n":
   ```bash
   docker-compose up -d
   ```

2. **Puerto 5678 ocupado:**
   ```bash
   # Mac/Linux
   lsof -i :5678
   
   # Cambiar puerto en docker-compose.yml si es necesario
   # de "5678:5678" a "8080:5678"
   ```

3. **Docker Desktop no está corriendo:**
   - Abrir Docker Desktop desde Aplicaciones (Mac/Windows)
   - En Linux: `sudo systemctl start docker`

---

## Credenciales incorrectas en N8N

**Síntoma:** "Wrong username or password"

**Solución:**

1. Verificar credenciales en .env:
   ```bash
   cat .env | grep N8N_BASIC_AUTH
   ```

2. Reiniciar N8N después de cambiar .env:
   ```bash
   docker-compose down
   docker-compose up -d
   ```

3. Si aún no funciona, limpiar volumen:
   ```bash
   docker-compose down
   docker volume rm agent-recruiter_n8n_data
   docker-compose up -d
   ```

---

## Claude API error 401

**Síntoma:** Workflow falla con error 401 Unauthorized

**Solución:**

1. Verificar formato de API key:
   - Debe empezar con `sk-ant-api03-`
   - Sin espacios ni comillas

2. Verificar que la key sea válida en: https://console.anthropic.com/settings/keys

3. Actualizar .env y reiniciar:
   ```bash
   nano .env
   docker-compose restart
   ```

---

## Claude API error 429

**Síntoma:** "rate_limit_error" o "too many requests"

**Solución:**

- **Inmediata:** Esperar 1 minuto y reintentar

- **Permanente:** Reducir ofertas procesadas:
  - En "Buscar en Adzuna", cambiar `results_per_page` de 20 a 10
  - Aumentar `batchInterval` en "Claude Evalua Job" de 2000 a 5000

---

## No se encuentran ofertas

**Síntoma:** Workflow retorna 0 ofertas

**Soluciones:**

1. **Simplificar términos de búsqueda:**
   ```javascript
   // ❌ Muy específico
   what: 'senior react developer typescript graphql apollo next.js'
   
   // ✅ Mejor
   what: 'react developer'
   ```

2. **Reducir exclusiones:**
   ```javascript
   // ❌ Muy restrictivo
   what_exclude: 'junior intern entry-level mid-level graduate'
   
   // ✅ Mejor
   what_exclude: 'junior intern'
   ```

3. **Agregar más países:**
   ```javascript
   return [
     { json: { country: 'us', what: 'tu búsqueda', what_exclude: 'junior' } },
     { json: { country: 'gb', what: 'tu búsqueda', what_exclude: 'junior' } },
     { json: { country: 'ca', what: 'tu búsqueda', what_exclude: 'junior' } }
   ];
   ```

---

## Todas las ofertas tienen score 0

**Síntoma:** Claude da score 0 a todas las ofertas

**Causa:** No personalizaste tu perfil

**Solución:**

1. Abrir workflow en N8N
2. Abrir nodo "Preparar Request Claude1"
3. Reemplazar el perfil de Félix con TU información
4. Usa `examples/perfil_felix_ejemplo.txt` como guía
5. Guardar y ejecutar nuevamente

---

## Archivo HTML no se genera

**Síntoma:** No hay `jobs_encontrados.html`

**Soluciones:**

1. **Verificar directorio shared:**
   ```bash
   mkdir -p shared
   chmod 777 shared
   ```

2. **Verificar permisos:**
   ```bash
   # Mac/Linux
   chmod -R 777 shared/
   ```

3. **Verificar que el workflow llegó hasta el nodo "Guardar en Archivo":**
   - En N8N, ver qué nodos están en verde
   - Si "Guardar en Archivo" no está verde, revisar el nodo anterior

---

## Docker usa mucho espacio

**Síntoma:** Docker ocupa muchos GB

**Solución:**

```bash
# Ver uso de espacio
docker system df

# Limpiar (CUIDADO: eliminará volúmenes sin usar)
docker system prune
```

---

## Workflow se detiene a mitad de ejecución

**Síntoma:** El workflow no termina

**Posibles causas:**

1. **Timeout en un nodo:**
   - Abrir el nodo problemático
   - Settings → Timeout → Cambiar de 30s a 120s

2. **API temporalmente caída:**
   - Verificar en:
     - Claude: https://status.anthropic.com
     - Adzuna: probar manualmente en https://www.adzuna.com

3. **Memoria insuficiente:**
   ```bash
   docker stats  # Ver uso de memoria
   ```
   - Si N8N usa >90%: reiniciar Docker Desktop
   - O aumentar memoria en Docker Desktop settings

---

## N8N muy lento

**Soluciones:**

1. **Aumentar recursos de Docker:**
   - Docker Desktop → Settings → Resources
   - CPU: 4 cores
   - Memory: 4 GB

2. **Limpiar workflows antiguos en N8N**

3. **Reiniciar:**
   ```bash
   docker-compose restart
   ```

---

## Error "ECONNREFUSED" o "Network error"

**Síntoma:** Workflow falla con error de conexión

**Soluciones:**

1. **Verificar conexión a internet:**
   ```bash
   ping google.com
   curl https://api.adzuna.com
   curl https://api.anthropic.com
   ```

2. **Verificar firewall/antivirus** no bloquea Docker

3. **Si estás en red corporativa**, agregar proxy en docker-compose.yml:
   ```yaml
   environment:
     - HTTP_PROXY=http://proxy:port
     - HTTPS_PROXY=http://proxy:port
   ```

---

## ¿Aún tienes problemas?

Si ninguna solución funcionó:

1. **Revisar logs detallados:**
   ```bash
   docker-compose logs -f --tail=100
   ```

2. **Abrir un Issue en GitHub:**
   - Ir a: https://github.com/[usuario]/agent-recruiter/issues
   - Incluir:
     - Descripción del problema
     - Pasos para reproducirlo
     - Logs relevantes
     - Tu sistema operativo

3. **Unirse a discusiones:**
   - GitHub Discussions: https://github.com/[usuario]/agent-recruiter/discussions

---

**Última actualización:** Julio 2026
