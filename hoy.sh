#!/usr/bin/env bash
# Crea la entrada de hoy en diario/ (o de la fecha indicada) y la abre si hay $EDITOR.
# Uso: ./hoy.sh [YYYY-MM-DD]
set -euo pipefail
cd "$(dirname "$0")"

fecha="${1:-$(date +%F)}"
if ! date -d "$fecha" +%F >/dev/null 2>&1 || [ "$(date -d "$fecha" +%F)" != "$fecha" ]; then
  echo "Fecha inválida: $fecha (formato YYYY-MM-DD)" >&2
  exit 1
fi

archivo="diario/$fecha.md"
if [ -e "$archivo" ]; then
  echo "Ya existe: $archivo"
else
  sed "s/{{FECHA}}/$fecha/" plantillas/dia.md > "$archivo"
  echo "Creado: $archivo"
fi

if [ -n "${EDITOR:-}" ] && [ -t 1 ]; then
  exec "$EDITOR" "$archivo"
fi
