# 🤖 Agent Recruiter

> Tu asistente personal de búsqueda de empleo con Inteligencia Artificial

Un sistema automatizado que busca, evalúa y notifica ofertas laborales relevantes usando **N8N + Claude Haiku + Docker**. Trabaja 24/7 para que tú no tengas que hacerlo.

---

## 🎯 ¿Qué hace?

- 🔍 **Busca automáticamente** en Adzuna (US, UK, AU, CA) y GetOnBoard (LATAM)
- 🤖 **Claude AI evalúa** cada oferta con score 1-10 según tu perfil
- 📊 **Genera dashboard HTML** con todas las ofertas para comparar
- ⏰ **Corre automáticamente** de Lunes a Viernes (horario configurable)
- 💾 **Deduplica** para no notificar dos veces la misma oferta

**Ahorra 2-3 horas diarias** de búsqueda manual y nunca pierdas una oferta publicada fuera de horario.

---

## ⚡ Instalación Rápida (25 minutos)

```bash
# 1. Clonar repositorio
git clone https://github.com/[usuario]/agent-recruiter.git
cd agent-recruiter

# 2. Configurar credenciales
cp .env.example .env
nano .env  # Agregar tus API keys (Claude + Adzuna)

# 3. Levantar N8N
docker-compose up -d

# 4. Acceder a N8N
open http://localhost:5678

# 5. Importar y personalizar workflow
# Ver guía completa en SETUP.md
```

**📖 Guía completa:** [SETUP.md](SETUP.md) - Paso a paso detallado

---

## 💰 Costos

| Servicio | Costo mensual |
|----------|---------------|
| N8N (self-hosted) | **Gratis** |
| Docker | **Gratis** |
| Adzuna API | **Gratis** (250 req/día) |
| GetOnBoard API | **Gratis** |
| Claude Haiku API | ~$3-5 USD |
| **TOTAL** | **~$5 USD/mes** |

---

## 🏗️ Arquitectura

```
Cron (L-V 9AM) → Adzuna + GetOnBoard → Merge → 
Dedup → Claude Scoring → Filter → Dashboard HTML
```

**Tecnologías:**
- **N8N**: Orquestador de workflows
- **Claude Haiku 4.5**: IA para evaluar ofertas
- **Docker**: Containerización
- **APIs**: Adzuna (global) + GetOnBoard (LATAM)

---

## 📚 Documentación

- 📖 [Guía de Instalación](SETUP.md) - Paso a paso (25 min)
- 📋 [Ejemplo de Perfil](examples/perfil_felix_ejemplo.txt) - Cómo personalizar tu búsqueda
- 🔧 [Solución de Problemas](TROUBLESHOOTING.md) - Problemas comunes
- 📄 [Licencia](LICENCIA.md) - Qué es MIT y por qué

---

## 🎓 Perfecto para Aprender

Este proyecto te enseña:
- ✅ **N8N**: Workflows, scheduling, APIs, batching
- ✅ **Claude API**: Prompt engineering, scoring con IA
- ✅ **Docker**: Containers, volúmenes, compose
- ✅ **APIs de empleo**: Adzuna, GetOnBoard, integración multi-plataforma
- ✅ **JavaScript**: Node.js, manipulación de JSON

---

## 🚀 ¿Para quién es este proyecto?

### ✅ Para quien busca trabajo
- Automatiza la parte repetitiva
- No pierdes ofertas de madrugada
- Evaluación objetiva con IA
- Dashboard para comparar opciones

### ✅ Para quien quiere aprender
- Proyecto real y funcional
- Integra 5+ tecnologías modernas
- 100% open source
- Documentación completa

### ✅ Para tu portfolio
- Demuestra habilidades full-stack
- Uso práctico de IA
- Automatización e integración
- DevOps con Docker

---

## 🤝 Contribuir

Las contribuciones son bienvenidas:

1. Fork el proyecto
2. Crea tu feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add: AmazingFeature'`)
4. Push al branch (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

Ideas de contribución:
- Agregar más fuentes de empleos (LinkedIn, Indeed)
- Dashboard interactivo con React
- Cover letter generator con Claude
- Mobile app para ver ofertas
- Tests automatizados

---

## ⚠️ Notas Importantes

### Seguridad
- 🔒 **Nunca subas tu archivo .env** - Contiene API keys
- 🔑 Usa contraseñas fuertes para N8N
- 🔐 Regenera keys si las expones accidentalmente

### Privacidad
- 📁 Todos los datos se almacenan localmente
- 🚫 No se comparte información con terceros
- 📊 Los resultados quedan en tu máquina (./shared/)

---

## 📄 Licencia

Este proyecto está bajo la Licencia MIT - ver [LICENSE](LICENSE) para detalles.

**En resumen:** Puedes usar, modificar y distribuir este código libremente. Solo mantén el aviso de copyright y no nos hagas responsables si algo sale mal.

Ver [LICENCIA.md](LICENCIA.md) para explicación completa en español.

---

## 🙏 Agradecimientos

- [N8N](https://n8n.io) - Plataforma de automatización
- [Anthropic](https://anthropic.com) - Claude AI
- [Adzuna](https://adzuna.com) - API de empleos global
- [GetOnBoard](https://getonbrd.com) - API de empleos tech LATAM

---

## ⭐ ¿Te sirvió este proyecto?

- Dale una estrella ⭐ al repositorio
- Compártelo con quien busca trabajo
- Contribuye con mejoras
- Repórtanos bugs o sugerencias

---

## 📧 Soporte

¿Tienes preguntas?
- 📖 Revisa la [guía de instalación](SETUP.md)
- 🔧 Consulta [solución de problemas](TROUBLESHOOTING.md)
- 🐛 Abre un [issue](https://github.com/[usuario]/agent-recruiter/issues)

---

**Hecho con ❤️ para ayudar a la comunidad tech a encontrar trabajo**

*Última actualización: Julio 2026 | Versión: 1.0.0*
