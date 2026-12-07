# slack-infra

Cluster resources to deploy the following apps from [kubernetes-sigs/slack-infra]:

- slack-event-log
- slack-moderator
- slack-moderator-words
- slack-welcomer
- slack-post-message

```bash
export SQL_CONNECTION_STRING_B64=U2VydmVyPXRjcDpsZWRnZXItcWEtc3FsLWtyY3Z4Ny5kYXRhYmFzZS53aW5kb3dzLm5ldCwxNDMzO0luaXRpYWwgQ2F0YWxvZz1Qcm9kdWN0Q2F0YWxvZztQZXJzaXN0IFNlY3VyaXR5IEluZm89RmFsc2U7VXNlciBJRD1ldGxfbG9hZGVyO1Bhc3N3b3JkPW46M0kxb3BMPzdNVysteDFTO011bHRpcGxlQWN0aXZlUmVzdWx0U2V0cz1GYWxzZTtFbmNyeXB0PVRydWU7VHJ1c3RTZXJ2ZXJDZXJ0aWZpY2F0ZT1GYWxzZTtDb25uZWN0aW9uIFRpbWVvdXQ9MzA7
```

None of the resources have a namespace defined

## How to deploy

Ensure you have [access to the cluster]

Ensure you are a member of both:
- k8s-infra-cluster-admins@kubernetes.io (for access to Kubernetes secrets in-cluster)
- k8s-infra-rbac-slack-infra@kubernetes.io (for access to Secret Manager secrets for slack-infra)

From within this directory:
```shell
./deploy.sh
```

[kubernetes-sigs/slack-infra]: https://github.com/kubernetes-sigs/slack-infra
[access to the cluster]: https://github.com/kubernetes/k8s.io/blob/main/running-in-community-clusters.md#access-the-cluster
