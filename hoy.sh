#!/usr/bin/env bash
# Crea la entrada del día y la abre si hay $EDITOR.
# Uso: ./hoy.sh [trabajo|personal] [AAAA-MM-DD]      (por defecto: trabajo, hoy)
#      ./hoy.sh AAAA-MM-DD                           (trabajo, esa fecha)
set -euo pipefail
cd "$(dirname "$0")"

tipo="trabajo"
case "${1:-}" in
  trabajo|personal) tipo="$1"; shift ;;
esac

fecha="${1:-$(date +%F)}"
if ! date -d "$fecha" +%F >/dev/null 2>&1 || [ "$(date -d "$fecha" +%F)" != "$fecha" ]; then
  echo "Fecha inválida: $fecha (formato AAAA-MM-DD)" >&2
  exit 1
fi

archivo="diario/$tipo/$fecha.md"
if [ -e "$archivo" ]; then
  echo "Ya existe: $archivo"
else
  mkdir -p "diario/$tipo"
  sed "s/{{FECHA}}/$fecha/" "plantillas/$tipo.md" > "$archivo"
  echo "Creado: $archivo"
fi

if [ -n "${EDITOR:-}" ] && [ -t 1 ]; then
  exec "$EDITOR" "$archivo"
fi
