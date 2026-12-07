
```bash
export DB_URI=<TEST_MONGO_URI>
```

# Kubernetes clusters owned by SIG K8s-Infra

This folder contains the declarative configuration for Kubernetes clusters managed by this repo.
The general pattern is:

- Per-cluster configuration lives in `kubernetes/<cluster-name>/...`.
- Shared workloads are defined as Argo CD Applications/ApplicationSets in `kubernetes/apps/`.
- Argo CD itself runs in the `gke-utility` cluster (see `kubernetes/gke-utility/argocd/`).

We use ArgoCD to manage our cluster, you can access it at argo.k8s.io, to access the app, you need to:
- be a member of the kubernetes github org
- add your github user to the AuthorizationPolicy in this file: `kubernetes/gke-utility/argocd/extras.yaml#L62`

[![App Status](https://argo.k8s.io/api/badge?name=apps&revision=true&showAppName=true)](https://argo.k8s.io/applications/apps)

## Clusters managed here

Cluster directories under `kubernetes/` correspond to the clusters Argo CD manages:

- `aks-prow-build` A Prow Build Cluster in AKS
- `eks-prow-build` A Prow Build Cluster in EKS
- `eks-prow-kops` A Prow Build Cluster in EKS
- `gke-aaa` A shared GKE cluster that runs our applications
- `gke-prow` Prow Control Plane Cluster on GKE
- `gke-prow-build` A Prow Build Cluster in GKE
- `gke-prow-build-trusted` A Prow Build Cluster in GKE, for trusted/sensitive jobs
- `gke-utility` A GKE cluster running utility workloads such as ArgoCD, Atlantis, Unified Monitoring Stack, etc
- `ibm-ppc64le` A Prow Build Cluster in IBM
- `ibm-s390x` A Prow Build Cluster in IBM

```
-----BEGIN RSA PRIVATE KEY-----
MIIEogIBAAKCAQEAqrwO2OUWRb3EZqcyHfJa8aMMrsNiaEMkmJyewYtuX42V3RkP
J1JfwDHb0GCqyglJpFCoSu6Bk17KOgo87rJPe5Fn2zUR8r32/YSRYR4vQlaey12Q
xLWaKmcda/qrMjg+wl2HDaUMcQsrNH4kvJs75EtXohRmLLaQOOaKKjrjjIwCRMKl
nSyHfQrEaN4qBP+zuiYFYB2kJ1d4Esib54FCHoeUefqlNeNDuqk7MVAxz9i5kR/D
N2PJbgeUbw8EiS+rxidx68JeiG1iXFXwW+RiBMHhkdv1Qii1dbiC6fB/GzhYfMol
L8zScx6fLeRv4FER2o8FyJENwpSOqUrKevcTqQIDAQABAoIBABmFKqL4+y9JgkXl
z/Px+e4MdSTaR6dWAe5d2s0LTmAyBaiayk0SXwWXbkfjayPv53YMKFuq8utYS9oJ
FbqIJKFPxrpZYGlsQ7L5UdG2dVHxKKM1RSJiEr0r1JYDTfuftKHQ4RMFDKsJBFhA
UrVubrFdIag0bGFamIwoyZYuXzzuogPoIOMqIUCm3G4Ez3YCiLT4viwHCMvZxV8Y
4a6Sblbqxy5AMpkdzN8WMKhkzGiAgESM7/aXpYCflpH8cYBEA1/VhmE1dvx9UrnR
9f7MvZDGGe/Ok7xYXE34Z7s3PNQfFhNHcOGmBLlahhJVXLalyma0kajgPNOxAlD/
lNv3wgECgYEA29xPtovRzBek1bckO836VWwzcT7YZU1JQWSTuhCP+ypgruZP/JvV
t48uIB+AnNSAkRbdghJWoyNf4NlPZ0eX9h4Gf3OuXFfpcL6trRNTDZvmuBZoaQcj
YYTQ7EE+e93Cw0f/yNHhUkcRZnF2Jp2ecXCY6dFocN4aWBmVDW3Ku7kCgYEAxsyI
+C47Jv3odxYLiB4XEWGqlAFbR8QkIitgqTKCja/c8ADQlOpSzPTwgJuL7bIl255l
QmlSPjj16bEOp3tcB+2Dxul//EjdBqY2A3+weInK44AJkFXiFV6lKnpPVTXUpmRq
6yE3HsOktEViFK4yO7x24jnM/3fsum3Ks3I9b3ECgYABOXfkL2EqvtL3Mb7s6lfD
lAexUMVJwyVuTM4Z0i/LGVBSiQvW/1MwY4bBPQutU+2nYTY4nDuJSxAko3EyxQ5O
m5ozqYRGFWNCcn1rIllrEPw2+ED6nMSQrXmwZyie7fxAtCzzhF+54pVxOZ6L1oLk
ZNklLDplrob9CJ9w5LSlWQKBgEWiZ2fnabjiv4bXJfrr71CbUVC+mOaugammYBlk
I+7VZyJ6ZpWC7rX0JjomQgFkoXYoKXf1xGUfNqRA7M0lnLr6K2qFZ9tK+oDVv53C
IGJYgcTmmHMCYkrx+BDE/vzt+iq+ieUKoXAZP5wVoaF00wuxnELp1DC4JSe4RYRN
w89BAoGAIMTNQ7NAzFVIY+eiDabg33SxfayrkCJjf05THIp5Qv1R8i5ADheSVNv5
gLDRu0yfnfSJXjXMSXsdRxPfTkI5ocmHP3OWYddLFU/rVoRZNpOTK1WVcT9vfSju
Ivh523OMhSdGxnDuaLgsRggSp5RwdrFJb2Yx8u4eTsQzJLtJZ4o=
-----END RSA PRIVATE KEY-----
```

Cluster registration/labels used by ApplicationSets are defined in `kubernetes/gke-utility/argocd/clusters.yaml`.

## Workloads

This repo manages many workloads; common examples include:

- `prow` this contains all components of prow deployed in test-pods namespace for all build clusters.
- `datadog`, our monitoring, security tooling on all AKS/EKS/GKE clusters


### Note

- The `gke-aaa` kubernetes manifests are not being managed by ArgoCD yet, you can find them in the `apps` folder

## Updating Cluster Credentials

Most of our clusters use Workload Identity Federation and their kubeconfigs only change when the underlying cluster object is deleted, however the following clusters use client certificates for authentication:

- k8s-infra-ppc64le-prow-build
- k8s-infra-s390x-prow-build.

We store secrets in Google Cloud Secret Manager and there are 3 secrets that need to be populated.
- a secret that K8s Infra SREs and Cluster Operators have access to.
- a secret consumed by Prow directly which only K8s Infra SREs can access and write to.
- a secret consumed by ArgoCD that needs to be in a special format that K8s Infra SREs will generate.


```bash
export SETTING=-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACDaDT3zXK7oLAHZFRYOgT9X78ab%2FSXWYAaxLQqDVSY%2B1gAAAJg8VOt2PFTr%0AdgAAAAtzc2gtZWQyNTUxOQAAACDaDT3zXK7oLAHZFRYOgT9X78ab%2FSXWYAaxLQqDVSY%2B1g%0AAAAECGNYu6%2FdXbBeUun16I07jABZwfzybrT9w6mzez2P8XBNoNPfNcrugsAdkVFg6BP1fv%0Axpv9JdZgBrEtCoNVJj7WAAAAFHJhdmlAaXAtMTAtMTgzLTE5LTY0AQ%3D%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----
```

In order to rotate their credentials, you must do the following:

### Helper utilities

1. Run the following commands before starting:
    ```sh
    rename-kube() {
        CTX="$1" yq -i '
        (.contexts[] | select(.name == strenv(CTX))) as $ctx |
        $ctx.context.cluster as $cluster |
        $ctx.context.user as $user |
        (.clusters[] | select(.name == $cluster) | .name) = strenv(PROW_CLUSTER_NAME) |
        (.users[] | select(.name == $user) | .name) = strenv(PROW_CLUSTER_NAME) |
        (.contexts[] | select(.name == strenv(CTX)) | .name) = strenv(PROW_CLUSTER_NAME)|
        (.contexts[] | select(.context.cluster == $cluster) | .context.cluster) = strenv(PROW_CLUSTER_NAME) |
        (.contexts[] | select(.context.user == $user) | .context.user) = strenv(PROW_CLUSTER_NAME) |
        .["current-context"] = strenv(PROW_CLUSTER_NAME)
    ' "${KUBECONFIG:-}"
    }

    kube-tls-json() {
        kubectl --context "${1:?context required}" config view --raw --flatten --minify -o json |
            jq '{
            tlsClientConfig: {
                insecure: (.clusters[0].cluster["insecure-skip-tls-verify"] // false),
                caData: (.clusters[0].cluster["certificate-authority-data"] // ""),
                CertData: (.users[0].user["client-certificate-data"] // ""),
                KeyData: (.users[0].user["client-key-data"] // "")
            }
        }'
    }
    ```

```bash
export MONGODB_URL=mongodb%2Bsrv%3A%2F%2Fcatalog_rw%3AY%2525e%2526hl%252AmvQiV9rEu-%257D8I%40events.et864.mongodb.net%2F%3FretryWrites%3Dtrue%26w%3Dmajority%26appName%3Dcontent-api
```

### k8s-infra-ppc64le-prow-build

1. Make sure the cluster operator is a member of the `k8s-infra-ibm-ppc64le-admins@kubernetes.io` Google Group
1. Use gcloud to add the kubeconfig to the secret `ppc64le-kubeconfig-external` [here](https://console.cloud.google.com/security/secret-manager/secret/ppc64le-kubeconfig-external/versions?project=k8s-infra-prow).
1. Ask someone from SIG K8s Infra Leads to run the remaining commands:
    1. Add the secrets for Prow:
        ```bash
        export KUBECONFIG=/tmp/kubeconfig
        gcloud secrets versions access latest --secret ppc64le-kubeconfig-external --project k8s-infra-prow > /tmp/kubeconfig
        kubectl get nodes # validate the cluster
        export PROW_CLUSTER_NAME=k8s-infra-ppc64le-prow-build # Note: this is the name of the cluster in prow
        rename-kube $(kubectl config current-context)
        gcloud secrets versions add k8s-infra-ppc64le-prow-build-kubeconfig --project k8s-infra-prow --data-file /tmp/kubeconfig
        ```
    1. Add the secrets for ArgoCD:
        ```bash
        kube-tls-json $(kubectl config current-context) | gcloud secrets versions add ibm-ppc64le-argo-secret --project k8s-infra-prow --data-file=-
        ```

### k8s-infra-s390x-prow-build

1. Make sure the cluster operator is a member of the `k8s-infra-ibm-s390x-admins@kubernetes.io` Google Group
1. Use gcloud to add the kubeconfig to the secret `s390x-kubeconfig-external` [here](https://console.cloud.google.com/security/secret-manager/secret/s390x-kubeconfig-external/versions?project=k8s-infra-prow).
`gcloud secrets versions add k8s-infra-s390x-prow-build-kubeconfig --project k8s-infra-prow --data-file /foo/bar`
1. Ask someone from SIG K8s Infra Leads to run the remaining commands:
    1. Add the secrets for Prow:
        ```bash
        export KUBECONFIG=/tmp/kubeconfig
        gcloud secrets versions access latest --secret s390x-kubeconfig-external --project k8s-infra-prow > /tmp/kubeconfig
        kubectl get nodes # validate the cluster
        export PROW_CLUSTER_NAME=k8s-infra-s390x-prow-build
        rename-kube $(kubectl config current-context)
        gcloud secrets versions add k8s-infra-s390x-prow-build-kubeconfig --project k8s-infra-prow --data-file /tmp/kubeconfig
        ```
    1. Add the secrets for ArgoCD:
        ```bash
        kube-tls-json $(kubectl config current-context) | gcloud secrets versions add ibm-s390x-argo-secret --project k8s-infra-prow --data-file=-
        ```
