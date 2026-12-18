$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
kubectl apply -f k8s/00-namespace.yaml
foreach ($name in 'prometheus','grafana') {
    kubectl -n bookstore create configmap $name --from-file=$name --dry-run=client -o yaml | kubectl apply -f -
}
kubectl apply -f k8s
kubectl -n bookstore rollout restart deployment/prometheus deployment/grafana
kubectl -n bookstore get pods,svc,pvc
