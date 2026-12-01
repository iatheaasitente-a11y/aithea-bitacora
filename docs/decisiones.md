# Decisiones

| Fecha | Decisión | Por qué |
|---|---|---|
| 2026-12-01 | La oficina de agentes va en su propio repo (`aithea-oficina`); este repo queda para la bitácora | separar diario y código |
| 2026-12-01 | **Grok** (API de xAI) es el jefe; `aithea-oficina` el orquestador; Claude Code agente técnico de reserva | Grok conversa y decide; Claude Code tiene cuota limitada |
| 2026-12-01 | Ninguna herramienta de Grok ejecuta acciones irreversibles: solo crean solicitudes de aprobación | control humano |
| 2026-12-01 | Heimdall solo con Ollama local; vive en Madre | los datos personales no salen del equipo |
| 2026-12-01 | Ollama accesible solo por Tailscale | no exponer modelos a la red de casa ni a Internet |
| 2026-12-01 | Bitácora de trabajo y diario personal en este repo, en carpetas separadas; la oficina no lee el personal por defecto | un solo sitio para escribir cada día, con privacidad |
