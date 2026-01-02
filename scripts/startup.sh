kind create cluster --config=infra/cluster.yaml

sh scripts/load.sh

kubectl apply -f infra/gateway-api/standard-install.yaml
kubectl apply -f infra/metallb/metallb.yaml
sleep 30

kubectl apply -f infra/metallb/resources/metallb.yaml
kubectl apply -f infra/istio/istio-base/manifest.yaml
kubectl apply -f infra/istio/istiod/manifest.yaml
sleep 30

kubectl apply -f infra/istio/istio-cni/manifest.yaml
sleep 30

kubectl apply -f infra/istio/ztunnel/manifest.yaml
kubectl apply -f infra/istio/istio-ingressgateway/manifest.yaml
kubectl apply -f infra/grafana/grafana.yaml
kubectl apply -f infra/prometheus/prometheus.yaml
kubectl apply -f infra/kiali/kiali.yaml
kubectl apply -f workloads/frontend.yaml
kubectl apply -f workloads/backend.yaml
