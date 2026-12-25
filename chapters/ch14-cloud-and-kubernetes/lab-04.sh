# Mastering ClickHouse, Chapter 14: Lab: ClickHouse on Kubernetes with the official operator
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

kubectl create namespace lumen
kubectl apply -n lumen -f lumen.yaml
kubectl get pods -n lumen -w
