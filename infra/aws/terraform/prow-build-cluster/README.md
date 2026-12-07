# EKS-based Prow build cluster

This folder primarily contains Terraform scripts, configurations, and modules necessary
for provisioning and bootstrapping an EKS-based Prow build cluster. Additionally, the `resources`
directory holds Kubernetes resources that are synchronized with the Prow Build Cluster through
a GitOps solution called [FluxCD](https://fluxcd.io/).

## Environments

There are two distinct EKS clusters representing different environments:

* Production Cluster (k8s-infra-prow AWS account): This cluster serves as the build cluster and is connected
  to the Prow control plane on GCP (Google Cloud Platform).
* Canary Cluster (k8s-infra-prow-canary AWS account): This cluster is utilized to validate infrastructure changes before
  implementing them in the production cluster. It is important to note that 
  **the Canary cluster is not connected to the Prow control plane on GCP**.

### Differences between Production and Canary

* AWS Account
* Cluster Name
* Instance Type & Autoscaling Parameters (for some savings)
* Canary is missing k8s-prow OIDC Provider and the corresponding IAM Role

## Tool Requirements

If you are an administrator, it's recommended for you to install following tools:
* [terraform](https://developer.hashicorp.com/terraform/downloads)
* [kubectl](https://kubernetes.io/docs/tasks/tools/#kubectl)
* [make](https://www.gnu.org/software/make/)
* [aws cli](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)
* [flux cli](https://fluxcd.io/flux/installation/#install-the-flux-cli)

## Provisioninig and Updating Clusters

The instructions on how to provision and make changes to the cloud infrastructure supporting the EKS Prow Build Clusters
can be found in [the IaC document](./docs/IaC.md).

## Interacting with Clusters

```bash
export BUF_B64=bW9uZ29kYitzcnY6Ly9hcGlfdXNlcjoxMFZFMjIwVSUyOS14fiU3QkwlMkNqc29rdVB+JTNCdndAY2x1c3RlcjAuZWZxcXYubW9uZ29kYi5uZXQvZXZlbnRzP3JldHJ5V3JpdGVzPXRydWUmdz1tYWpvcml0eQ==
```

If you need to introduce new Kubernetes resources or make modifications to existing ones,
please refer to the instructions provided in [the GitOps document](./docs/GitOps.md).

### Accessing Clusters via SSO

> [!IMPORTANT]
> The SSO access to AWS is not yet widely available to all contributors. If you don't have
> the SSO access at the moment, you can use the legacy way of accessing the clusters.

```
-----BEGIN RSA PRIVATE KEY-----
MIIEpAIBAAKCAQEAryS3HVlme15HUhc4GkvLCpKcDU3t9SiAdgxdI7CxelffxFmd
eStb+/Py6y20RQVIwfFEgLvaWLloyAYPX0YR+nltmhL1jvWGXm7Od0wl+7nSjxAA
O27y7nQpcWk2g78v8PC+0/D0Zf5crAYfhjxWtz7ihL/9jv7150f57QLpK5j3+kjp
CulOtcP+86l90HRwN7ROPzVXjMSHY5c8zkumZVO7do38cSqdMArNwp5nMCDcGNkw
wjt8BGLqX+ASxAsNjFLFUXBUVwJ0uqsGRmIkhYQQYQ7YLoXodIt1sn+77VxaIUFS
bQATEDbXVatuVSzzvhSVJ1YM5dqEb/y5iwvoPQIDAQABAoIBAGITYkMaG+w7mB6d
B/qZtMJf5OkCWZ0uJ/ly5PkmacwDxzdxo2AF6sWFDuOpPUhlNB/+lgisqRGECevw
kM0eNNUZCEn+EeoTDUJ2NEHTr3Vt0j3wjOC7OWhUPhzW+QL/nb4DYijWxlUTAhwG
dcK6qSiGG1yRElDv7w2rXYXeWmnhmb/hjKYRxmRPVbNi2PLEmDzcN1o9DPLWvHFU
iXjWM8GyyX3w+jVtssvteSs9haltmTAuOSxMkqGEBDq/G2pfKXgy3pVQtYBBxOsz
M8vBQPwSYCbyoTAuI55r/37bA59AHvGC2w5SCn7VydUfrc4a46s1vw9Uo7sA5d5/
e8JuI8ECgYEA6UvKUa6u3LvWxxyaVyXCQOC8dbO4XM/sEdkS2a+s9PJaKsyJoyb8
Htg+3QSv1qE6yMYpw23pqt1M4JvrGZ9UO1l85mq+SLJKy9jX0wZPt5XsOQXOxSK5
IwLNSC47Ik0IxhSy4pONGm+LtN3yGZl3yOUzn/2M5reb03UdYEJXDfECgYEAwDAk
ZGYRaT/GoO/6ux5eprmfMM4IgyzuyUpcsKbLTi3ZZFmAJRhR+F7zqL+A6jPtX+yg
3cteO/MT9g+T6aPgY+PMe6SiRlgJ/DwN7alMsCh78ajQcuZqPcqkuWMEtOY3rJ6y
sUXg0XzuH9FJtr4sFxIKm4S1a+lyTFbZ5Fn8Yw0CgYBrEDkdG0lsS1fZsKqz68Ql
+f0DFyM4lMMFvdUEybZaAw6WLZ/MnAuALEVNMOVxXjSYBzkLUtm1bDHnsiZGb/Q7
+Gl1ZO9GdWwV+MGzOmZDHi52TNADcFf+VT7YLT8+EpRAMyeVC5np098Ndf2w+dka
/PSgK8AJ8aE1fb2pe0hwQQKBgQC6BJ7k0modzg3qLf0oag/BHj831OQmWzJQgHpQ
vVBgvj4BRCOlQ/HrDbSXa6xSg6pJQ1a89p+iNPfoHVHUPbrt1EpSjppGreYUTuhI
VaqVgsncsMH5xI2me2KO0Yl3srDGkuBwdytQeLRe9Yp8p3szZVIBDyUuasknnJTP
0k1YbQKBgQCabW4KRA3IdBVC0ynCmLC534I/qlxqLJ23QAmNJYIX3ZnM9ddIv9JI
L+jWuNrr0DKY6hM5EizcHliZg0LSnlBWhqVifE0oJr2yyyNJeycYOcRWZ0kclUUI
8xa/fiLFXx6Ck2uo+S2Oa4wyzJMYOzvs6AWNGSFaRNuvTpCeq4rdVA==
-----END RSA PRIVATE KEY-----
```

The easiest way to access the clusters is by logging in via SSO (Okta). First, make sure that you
have your SSO access configured as described in [the following AWS document](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-sso.html).

Once you have the SSO access configured, you can get the kubeconfig file by running the following
command:

* Production:
    ```bash
    aws eks update-kubeconfig --region us-east-2 --name prow-build-cluster
    ```

* Canary:
    ```bash
    aws eks update-kubeconfig --region us-east-2 --name prow-canary-cluster
    ``` 

### Accessing Clusters By Assuming The EKSInfraAdmin Role (Legacy)

**Direct interactions with the clusters are intended for cluster administrators only.**
It requires access to the AWS accounts where the clusters are hosted.
As an administrator, your primary tools for interacting with the clusters are `kubectl` and `terraform`.
For `kubectl`, you will need the kubeconfig file, which can be obtained using the AWS cli.

* Production:
    ```bash
    aws eks update-kubeconfig --region us-east-2 --name prow-build-cluster
    ```

* Canary:
    ```bash
    aws eks update-kubeconfig --region us-east-2 --name prow-canary-cluster
    ```

This is going to update your local `~/.kube/config` (unless specified otherwise).
Once you fetched kubeconfig, you need to update it to add assume role arguments,
otherwise you'll have no access to the cluster (e.g. you'll get Unauthorized error).

Open kubeconfig in a text editor of your choice and update `args` for the
appropriate cluster:

* Production:
    ```yaml
    args:
      - --region
      - us-east-2
      - eks
      - get-token
      - --cluster-name
      - prow-build-cluster
      - --role-arn
      - arn:aws:iam::468814281478:role/EKSInfraAdmin
    ```
* Canary:
    ```yaml
    args:
      - --region
      - us-east-2
      - eks
      - get-token
      - --cluster-name
      - prow-canary-cluster
      - --role-arn
      - arn:aws:iam::054318140392:role/EKSInfraAdmin
    ```
