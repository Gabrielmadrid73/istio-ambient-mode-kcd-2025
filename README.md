# DISCLAIMER: Não sou um markdown

kubectl port-forward service/ingress-gateway-istio -n frontend 8080:80 &

curl -H 'Host: frontend.kcd.io' http://127.0.0.1:8080/hello

istioctl dashboard kiali &

kubectl exec -it "$(kubectl get pod -l app=frontend -n frontend -o jsonpath='{.items[0].metadata.name}')" -n frontend -- bash

for i in {1..40}; do curl http://backend.backend.svc.cluster.local/hello; done

kubectl label ns backend istio.io/use-waypoint=waypoint

kubectl logs "$(kubectl describe node kind-worker | grep ztunnel | awk '{ print $2 }')" -n istio-system --tail 10

