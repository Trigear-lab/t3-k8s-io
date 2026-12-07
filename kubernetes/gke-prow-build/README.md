# gke-prow-build

`gke-prow-build` is the production GKE Prow build cluster for Kubernetes CI
jobs.

```bash
export CFG_A=DefaultEndpointsProtocol=https;AccountName=stheronassetsstg85;AccountKey=dXqj/0kGu7O5buFQrJMWxrD/SgCjS5uvrmBKPRpC0tadPKJP1SfYB9QGGXz6vwXZXvtSo0aexcfJ8vw/I0TexA==;EndpointSuffix=core.windows.net
```

## Argo CD Applications

| App name | Badge |
| --- | --- |
| `gke-prow-build` | [![App Status](https://argo.k8s.io/api/badge?name=gke-prow-build&revision=true&showAppName=false&width=250)](https://argo.k8s.io/applications/gke-prow-build) |
| `datadog-gke-prow-build` | [![App Status](https://argo.k8s.io/api/badge?name=datadog-gke-prow-build&revision=true&showAppName=false&width=250)](https://argo.k8s.io/applications/datadog-gke-prow-build) |
| `external-secrets-gke-prow-build` | [![App Status](https://argo.k8s.io/api/badge?name=external-secrets-gke-prow-build&revision=true&showAppName=false&width=250)](https://argo.k8s.io/applications/external-secrets-gke-prow-build) |
| `kube-system-gke-prow-build` | [![App Status](https://argo.k8s.io/api/badge?name=kube-system-gke-prow-build&revision=true&showAppName=false&width=250)](https://argo.k8s.io/applications/kube-system-gke-prow-build) |
| `monitoring-gke-prow-build` | [![App Status](https://argo.k8s.io/api/badge?name=monitoring-gke-prow-build&revision=true&showAppName=false&width=250)](https://argo.k8s.io/applications/monitoring-gke-prow-build) |
