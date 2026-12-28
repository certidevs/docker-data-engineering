#!/usr/bin/env bash
# Entrar en un contenedor: exec, cp, attach y debug: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Para qué entrar en un contenedor ===

docker run -d --name web -p 127.0.0.1:8080:80 nginx:1.30-alpine

# === docker exec: otro proceso en el mismo contenedor ===

docker exec web nginx -v
docker exec -w /usr/share/nginx/html web ls
docker exec -e SALUDO=hola web sh -c 'echo $SALUDO desde $(hostname)'
docker exec web id -un
docker exec -u nginx web id -un
docker exec web curl-que-no-existe

docker exec -it web sh

# === docker cp: mover ficheros ===

docker cp web/index.html web:/usr/share/nginx/html/index.html
curl -s http://localhost:8080 | grep '<h1>'
docker diff web
docker exec web ls -ln /usr/share/nginx/html

docker cp web:/etc/nginx ./conf
docker cp web/. web:/usr/share/nginx/html/

docker stop web
docker cp web:/usr/share/nginx/html/index.html rescatado.html
docker start web

# === Qué hacen -i y -t ===

echo "ls /usr/share/nginx/html" | docker exec -i web sh

# === docker attach: conectarte al proceso principal ===

docker run -dit --name consola alpine:3 sh
docker attach consola

# === Contenedores sin shell ===

docker run -d --name portada-min -p 127.0.0.1:8081:80 -v ./web:/public:ro joseluisq/static-web-server:2
docker exec portada-min sh
docker debug portada-min -c 'ls -l /public; ps -e; curl -s http://localhost/ | grep h1'

# === Sin Docker Desktop: montar las herramientas ===

docker run --rm --pid container:portada-min --network container:portada-min \
  --mount type=image,source=busybox:musl,destination=/dbg -e PATH=/dbg/bin \
  --entrypoint /dbg/bin/sh joseluisq/static-web-server:2 \
  -c 'ps; wget -qO- http://127.0.0.1/ | grep h1; ls /proc/1/root/public; touch /dbg/x'

docker pull busybox:musl

# === Un diagnóstico completo ===

curl -s -o /dev/null -w "%{http_code}\n" http://localhost:8080/informe.html
docker logs web 2>&1 | grep -E "error|404"
docker exec web ls /usr/share/nginx/html
docker exec web grep -rn "root " /etc/nginx/conf.d/
docker exec web nginx -t
