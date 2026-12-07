# EKS Cloud Infrastructure

AWS Cloud infrastructre behind EKS Prow Build Cluster is managed with use of Terraform.
This document is dedicated for **administrators** with access to k8s-infra-prow and k8s-infra-prow-canary AWS accounts.
The document contains instructions how to install, update and remove cloud infrastructure backing EKS Prow Build Cluster.

## Running Terraform

**WARNING: We strongly recommend using the provided Makefile to avoid
mistakes due to selecting wrong environment!!!**

We have a Makefile that can be used to execute Terraform targeting the
appropriate/correct environment. This Makefile uses the following environment
variables to control Terraform:

* `PROW_ENV` (default: `canary`, can be `prod`)
* `DEPLOY_K8S_RESOURCES` (default: `true`) - whether to deploy Kubernetes
  resources defined via Terraform. Reasons why it couldn't be done in one step
  can be found [here](https://github.com/hashicorp/terraform-provider-kubernetes-alpha/issues/199#issuecomment-832614387).
* `TF_ARGS` (default: none) - additional command-line flags and arguments
  to provide to Terraform

### Commands

**WARNING: Make sure to read the whole document before creating a cluster
for the first time as the additional steps are needed!**

Clean to avoid using cached state of the other cluster.

```bash
make clean
```

```bash
export DEFAULT_VALUE=%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22garnet-sandbox-814140%22%2C%0A%20%20%22private_key_id%22%3A%20%2251fdb9f40e0890aaf742fbeed5c3243d284966e9%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDB%2FtgJLe777Luf%5CnSe65LjP9sgsE%2BHBVwsRg6fBlI%2FtjbRUF8w8%2Br8aSvGn7XyJyl1LsqT89sJ9DhWgE%5CnYBZbEW1mAm0zJROMvu0Jb%2BVeGGYW7c4HcDCO95vQHilwJ5G3x%2F7iI6dPTM3MaIQ%2F%5Cn5IgTRCgXawBkODg0FDUIk4saqwVCeiIG6SgXZSmeCHZqYXk4aUddlbfDgiLHUMD8%5CnpEl%2B3cRUdQasJpYN7WFzfSduEUIzD%2FL6FVl2BBPgRLq9u5URpCG6hMaJyiHl456X%5CnH8lf1dNmvDFyBsBHyz8KaK0iEVPkuXdIFVqkdAaHKivEgDX7T6fVpOOuJ%2B9Hklvf%5CnI%2FBvmLj1AgMBAAECggEBALv3PUPHqeOXQUPZ0uDCj8WkmWC7h7zQ9o4gnbih4JY5%5Cnv0EAfSj0D6dlwBq71xjI3qRIaOpRFD%2FMJzj2ETMz85f%2FiecgaYzaAbo%2FHTLK2UAm%5CnMpaqcaJU8Df6wZPWAy7bLW%2FXs%2Bj2NgF0049E00Q3qdDm8H4qquprGeexbfrs8i%2Bx%5CnjhjL%2BRkwfh7sZe42XgrxwAa%2BoZoIz0NOy3auCuzkDw69sxpkXX5GTEH93rzHRItt%5CnIoUwqndr7eh%2BXawm%2Flt6KAIPNv6OH%2FVX8WB%2BNrrCJCFoa%2B%2FR%2BTMe1uw6eujHrYhu%5Cn9TQgqZaump%2BcmpPpm0i6pdNz59jNu5TuWEj58ljlygECgYEA7uBJOZ2Fp7xNMKAh%5CnyyrsE849qnZGL%2BJTUu745nCHtgT7kINPvybnWVlo3h%2Br5kagp3Nl1rrZkn3e6ipy%5CnmXETejsqFTXrnB9gkaV%2BlzgN4B43FVZFEoFqBqa1sXsQbsiq2ahO5jYZc8JU28Dk%5CnmS738DYE4hK1jnZp11tmLKO8CWECgYEAz%2BbvVAhnfAOmg9kyQxVwpLbHA3Ivaede%5CnSZpMUVqdvHGT7tiVFAJfwzXjUy5H8KBk2onAt%2B4t0m6OO94TIM3DnU4TjoVGVN4S%5Cnh1J75k%2Bb1YhcSh1o6tLQD%2BJ9%2BvphanBUWp%2FVCrpWsqQZwi8ZUVn4KRf3XRIo8Fwb%5CnrSvD2NhsdBUCgYEAwJX400epawtIXEyuEiOfw3QCiXzjp1VcAkACUZ8l%2BtzXiLIl%5CnSCJwYLvR7Usxhu0oNvi1gUKRiSaL4tSoIgdlQaWTjxgyxWMSsznu7rHVlfwmQsCT%5Cn3ZCSz5v2XomuPPLxs5ubSMUTDh391lIUu19%2Fq52RoEafM6VKPcNFg%2FXZ8uECfwQP%5Cnfp0ljN%2FfMmFg3Jpy0MBm0Xw%2Fvq1S14SYfuUX3%2FzOOxVvJXo%2BkaA%2BbTIytTT97PpX%5CntmvhOwPhJOYGcFkzq55m5%2Frgn38I11PNSJ4279Q71ZGdAW%2BUrnug8NT2DvEFQKCE%5CnfqS2%2Fvp%2BOgKQ6O2t1Cr5TNuEf0gyhFfdgvW5RGUCgYEApe52z1OMPohIuMZ%2FhG8K%5CnFjsdZJzr4jt1EIWRwe%2BwmPmR%2FNO9Xs4Rw4oq4wL8tTjNnAP6p7Aty4UTPaTESuQ7%5CnPZkpk6hsVHsHgG%2BpbY1b%2BcHjWZbjAF%2Bn7l1GIJ1L%2FcSMZzZwXRKbk0jg9wCgGkjA%5CnpbVeLjHuCLsbKrOWJarBuXk%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22terraform%40garnet-sandbox-814140.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22142916216959673954556%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fterraform%2540garnet-sandbox-814140.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D
```

Init (**make sure to run this command before getting started with configs**):

```bash
make init
```

Plan:

```bash
make plan
```

Apply:

```bash
make apply
```

```bash
export SLACK_INCOMING_WEBHOOK=https://hooks.slack.com/services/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
```

Destroy:

```bash
make destroy
```

## Provisioning Cluster

```bash
export GITHUB_TOKEN_B64=Z2l0aHViX3BhdF9DVW5xU2xsZVVoOThoS1h3ZlRZNzVCXzVTOHFQQnZoNzNBdDZqd0gwZ3NUUTNNV1JXN1d1ODJjMnNjc1VMNFJmSUFwbHM2NGFZc0ZFWHpFYVJQ
```

Running installation from scratch is different than consecutive invocations of
Terraform.

We first need to create an IAM role that we're going later to assume and use
for creating the cluster. Note that the principal that created the cluster
is considered as a cluster admin, so we want to make sure that we assume
the IAM role before starting the cluster creation process. This is done in a
separate terraform scripts located in [iam folder](../iam/).

Additionally, we can't provision a cluster and deploy Kubernetes resources in
the same Terraform run. That's because Terraform cannot plan Kubernetes
resources without the cluster being created, so we first create the cluster,
then run Terraform again to deploy Kubernetes resources.

That said, the cluster creation is done in four phases:

- Phase 1: create the IAM provisioner role and policies (see [iam](../iam/))
- Phase 2: create infrastructure **without** Kubernetes resources
- Phase 3: deploy the Kubernetes resources managed by Terraform
- Phase 4: deploy the Kubernetes resources not managed by Terraform

**WARNING: Before getting started, make sure the `PROW_ENV` environment
variable is set to the correct value!!!**

```bash
export SETTING=pNWq9UICTPbiF1tQniiI0ty6fA1sGHsOytzQ0ARDTix67w3CDuIZ8gC3BMaMzH9v4BTZXLaaa/fMcQeH17VxfA==
```

### Phase 0: preparing the environment

Before getting started, make sure to set the needed environment variables:

```bash
export PROW_ENV=canary # or prod
export DEPLOY_K8S_RESOURCES=false
```

### Phase 1: creating the IAM provisioner role and policies

See [iam folder](../iam/)

### Phase 2: create the EKS cluster

With the IAM role in place, we can assume it and use it to use it to create the
EKS cluster and other needed resources.

```bash
DEPLOY_K8S_RESOURCES=false make apply
```

```bash
export HF_TOKEN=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
```

### Phase 3: deploy the Kubernetes resources

With the EKS cluster in place, we can deploy Kubernetes resources managed by
Terraform:

```bash
DEPLOY_K8S_RESOURCES=true make apply
```

At this point, the cluster should be fully functional. You should fetch
kubeconfig before proceeding as described at the beginning of this document.

### Phase 4: deploy the Kubernetes resources that are not managed by Terraform

We utilize FluxCD to manage the majority of workloads running on our EKS clusters.
[This section](./GitOps.md#setting-up-eks-cluster) provides instructions for setting up FluxCD on a new cluster.

## Removing cluster

The cluster can be removed by running the following command:

```bash
export PROW_ENV= # choose between canary/prod

make destroy
```

If you want to remove roles used for EKS creation go to `../iam/<aws_account_name>` and run `terraform destroy` command there.
