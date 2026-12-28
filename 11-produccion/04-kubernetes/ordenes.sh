#!/usr/bin/env bash
# De Compose a Kubernetes: Compose Bridge: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Un clúster en Docker Desktop ===

kubectl config use-context docker-desktop
kubectl get nodes

# === Convertir el proyecto ===

docker compose build
docker compose bridge convert

# === Desplegar y comprobar ===

kubectl apply -k out/overlays/desktop/
kubectl get pods,services -n tienda

kubectl exec -n tienda deploy/redis -- wget -qO- http://web:8000
kubectl exec -n tienda deploy/redis -- wget -qO- http://web:8000/fallo
kubectl scale -n tienda deploy/web --replicas=3
kubectl get pods -n tienda

kubectl get pods -n tienda
kubectl describe -n tienda deploy/web
kubectl logs -n tienda deploy/web --tail 20
