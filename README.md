# aithea-bitacora

Bitácora de **trabajo** y diario **personal**, un archivo por día. Sin secretos (claves, contraseñas, tokens).

> ⚠️ El diario personal solo debe escribirse con el repo en **privado**.

## Uso diario

```bash
./hoy.sh                     # diario/trabajo/AAAA-MM-DD.md de hoy (y lo abre con $EDITOR)
./hoy.sh personal            # diario/personal/AAAA-MM-DD.md de hoy
./hoy.sh trabajo 2026-11-30  # otra fecha
git add diario && git commit -m "diario: $(date +%F)" && git push
```

## Estructura

- `diario/trabajo/` — qué se hizo, qué queda, notas técnicas. La oficina de agentes lo lee (`consultar_bitacora`).
- `diario/personal/` — cómo estás, lo mejor del día, preocupaciones. La oficina **no** lo lee salvo que lo actives.
- `plantillas/trabajo.md` (Hecho / Pendiente / Notas) y `plantillas/personal.md`: edítalas a tu gusto.
- `docs/decisiones.md` — decisiones importantes que no quieres perder entre entradas.
