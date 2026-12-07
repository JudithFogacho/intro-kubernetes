#!/bin/sh
# Envía 100 peticiones nuevas a un Service desde el pod "tester" y cuenta
# cuántas respondió cada versión (o con error).
# Uso: ./rollouts/medir_trafico.sh <service>
# Requiere: kubectl run tester -n rollouts-demo --image=curlimages/curl:8.11.1 --restart=Never --command -- sleep 7200
kubectl exec -n rollouts-demo tester -- sh -c 'for i in $(seq 1 100); do r=$(curl -s -o /tmp/b -w "%{http_code}" http://$1/color); if [ "$r" = "200" ]; then cat /tmp/b; echo; else echo "ERROR-HTTP-$r"; fi; done' sh "$1" | tr -d '"' | sort | uniq -c | sort -rn
