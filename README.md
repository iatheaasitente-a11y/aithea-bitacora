# aithea-bitacora

Diario de trabajo del ecosistema. Un archivo por fecha en `diario/`. Sin secretos.

## Estado (5 de diciembre de 2026)

Este repo es el **diario** de la oficina, no el orquestador ni el código de los agentes. El plan de descargas, las máquinas (win1, win2, acer) y las fichas de cada agente están en el repo privado [aithea](https://github.com/iatheaasitente-a11y/aithea), rama `grok/plan-descargas` (`docs/trabajo/plan-descargas.md` y `docs/trabajo/agentes/`).

- Las entradas van en `diario/` (una por fecha). Las decisiones que no deben perderse entre días, en `docs/decisiones.md`.
- **Este repo es público:** no se escriben aquí contraseñas, tokens, datos personales ni IPs. Si en el futuro hay un diario personal, conviene hacer el repo privado antes de usarlo (hay una propuesta en el [PR #2](https://github.com/iatheaasitente-a11y/aithea-bitacora/pull/2), aún en borrador).

## Uso diario

```bash
./hoy.sh              # crea (si no existe) diario/AAAA-MM-DD.md de hoy y lo abre con $EDITOR
./hoy.sh 2026-11-30   # crea la entrada de otra fecha
git add diario && git commit -m "diario: $(date +%F)" && git push
```

La plantilla está en `plantillas/dia.md` (Hecho / Pendiente / Notas); edítala a tu gusto.

## Estructura

- `diario/` — una entrada por día, `AAAA-MM-DD.md`.
- `docs/decisiones.md` — decisiones importantes que no quieres perder entre entradas.
- `plantillas/` — plantilla de la entrada diaria.
