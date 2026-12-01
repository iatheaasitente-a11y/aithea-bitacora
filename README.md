# aithea-bitacora

Diario de trabajo del ecosistema. Un archivo por fecha en `diario/`. Sin secretos.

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
