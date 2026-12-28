#!/usr/bin/env bash
# Construye cada Dockerfile de las lecciones y valida cada fichero de Compose.
# Los de la lista no se construyen aquí por la razón que se indica.
set -uo pipefail
cd "$(dirname "$0")/.."

aparte=(
)

malos=()
while IFS= read -r f; do
  if printf '%s\n' "${aparte[@]:-}" | grep -qx "$f"; then
    echo "aparte  $f"
  elif salida=$(timeout 420 docker build -q -t leccion -f "$f" "$(dirname "$f")" 2>&1); then
    echo "bien    $f"
  else
    echo "MAL     $f"; echo "$salida" | grep -v '^$' | tail -n 6 | cut -c1-220 | sed 's/^/          /'
    malos+=("$f")
  fi
done < <(find [0-9]* -path '*/practicas' -prune -o -type f -name 'Dockerfile*' ! -name '*.dockerignore' -print | sort)

while IFS= read -r f; do
  if printf '%s\n' "${aparte[@]:-}" | grep -qx "$f"; then
    echo "aparte  $f"
  elif salida=$(docker compose -f "$f" config -q 2>&1); then
    echo "bien    $f"
  else
    echo "MAL     $f"; echo "$salida" | tail -n 4 | cut -c1-220 | sed 's/^/          /'
    malos+=("$f")
  fi
done < <(find [0-9]* -path '*/practicas' -prune -o -type f -name '*compose*.y*ml' -print | sort)

if [ "${#malos[@]}" -gt 0 ]; then
  printf '::error::%s\n' "${malos[@]}"
  exit 1
fi
