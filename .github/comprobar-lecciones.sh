#!/usr/bin/env bash
# Construye cada Dockerfile de las lecciones y valida cada fichero de Compose.
# Lo que no se construye con un «docker build» a secas lleva aquí lo que pide su lección.
#
# Uso, desde la carpeta del repositorio y con el laboratorio descargado
# (python3 datos/descargar.py):  .github/comprobar-lecciones.sh
set -uo pipefail
cd "$(dirname "$0")/.."

lab=datos/brujula-docker
[ -d "$lab" ] || { echo "Falta el laboratorio: python3 datos/descargar.py"; exit 1; }
aparte="$(mktemp -d)"
echo "token-de-ejemplo" > "$aparte/token.txt"
mkdir "$aparte/comun" && echo '{"moneda":"EUR"}' > "$aparte/comun/config.json"
ssh-keygen -q -t ed25519 -N '' -C clave-de-demo -f "$aparte/clave_demo"
openssl req -x509 -newkey rsa:2048 -nodes -days 2 -subj /CN=proxy.brujula.test \
  -keyout "$aparte/ca.key" -out "$aparte/proxy-brujula.crt" 2> /dev/null

# Los valores que cada lección pone en su fichero .env
export ENTORNO=desarrollo VERSION=1 IMAGEN=tienda:1

# Opciones que lleva la orden en la lección
opciones() {
  case "$1" in
    */Dockerfile.comun) echo "--build-context comun=$aparte/comun" ;;
    */Dockerfile.secreto) echo "--secret id=api_token,src=$aparte/token.txt" ;;
    */Dockerfile.ssh) echo "--ssh default=$aparte/clave_demo" ;;
  esac
}

# Ficheros que salen del laboratorio o de tu empresa: se añaden a una copia
añade() {
  case "$1" in
    */06-firma-imagenes/*/Dockerfile.web | */03-despliegue-continuo/Dockerfile) cp -R "$lab/web" "$2/" ;;
    */Dockerfile.con-ca) cp "$aparte/proxy-brujula.crt" "$2/" ;;
  esac
}

# Fallan a propósito: la lección enseña el error
falla_a_proposito() {
  case "$1" in
    */Dockerfile.fuera) return 0 ;; # la ruta se sale del contexto
    *) return 1 ;;
  esac
}

# Ficheros de Compose que se usan encima de otro
base() {
  case "$1" in
    */compose.https.yaml) echo "$lab/compose.yaml" ;;
    */compose.override.yaml | */compose.prod.yaml | */compose.pruebas.yaml) echo "$(dirname "$1")/compose.yaml" ;;
  esac
}

malos=()
resultado() { # fichero, código, salida
  local esperado=bien
  falla_a_proposito "$1" && esperado=MAL
  local real=bien
  [ "$2" -eq 0 ] || real=MAL
  if [ "$real" = "$esperado" ]; then
    [ "$real" = bien ] && echo "bien    $1" || echo "falla a propósito    $1"
  else
    echo "MAL     $1"
    echo "$3" | grep -v '^$' | tail -n 6 | cut -c1-220 | sed 's/^/          /'
    malos+=("$1")
  fi
}

while IFS= read -r f; do
  contexto="$(mktemp -d)"
  cp -R "$(dirname "$f")/." "$contexto"
  añade "$f" "$contexto"
  # shellcheck disable=SC2046
  salida=$(timeout 420 docker build -q -t leccion $(opciones "$f") -f "$contexto/$(basename "$f")" "$contexto" 2>&1)
  resultado "$f" $? "$salida"
done < <(find [0-9]* -path '*/practicas' -prune -o -type f -name 'Dockerfile*' ! -name '*.dockerignore' -print | sort)

while IFS= read -r f; do
  encima=()
  [ -n "$(base "$f")" ] && encima=(-f "$(base "$f")")
  salida=$(docker compose ${encima[@]+"${encima[@]}"} -f "$f" config -q 2>&1)
  resultado "$f" $? "$salida"
done < <(find [0-9]* -path '*/practicas' -prune -o -type f -name '*compose*.y*ml' -print | sort)

if [ "${#malos[@]}" -gt 0 ]; then
  printf '::error::%s\n' "${malos[@]}"
  exit 1
fi
