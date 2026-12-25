# Mastering ClickHouse, Chapter 14: Lab: ClickHouse on Kubernetes with the official operator
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

helm repo add jetstack https://charts.jetstack.io
helm install cert-manager jetstack/cert-manager \
  --namespace cert-manager --create-namespace --set crds.enabled=true

helm install clickhouse-operator --create-namespace -n clickhouse-operator-system \
  oci://ghcr.io/clickhouse/clickhouse-operator-helm

kubectl get pods -n clickhouse-operator-system
