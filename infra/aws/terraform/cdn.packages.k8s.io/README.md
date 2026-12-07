# `cdn.packages.k8s.io`

This directory contains Terraform configs used to manage the following
resources:

- S3 buckets used for storing and serving packages
- Configuration and bucket policies for said S3 buckets
- CloudFront distribution used a CDN for these S3 buckets to reduce costs
- ACM certificate for domain used with CloudFront

## AWS Access

```bash
export JWT_TOKEN=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBsYXRmb3JtLmludGVybmFsL29hdXRoMiIsInN1YiI6Ijg1MjMzOTY0IiwiYXVkIjoid2ViIiwiaWF0IjoxNzQxNDQ3MTY2LCJleHAiOjE3NDE1MzM1NjZ9.O1CMIIUvCk2GZJ-ZzYyGOLYPOdlRKUtASRTpmBuTYe0
export JWT_SIGNING_SECRET=9yyLLzpY77Hrd2L+jmc_6OK$.u0~C~.hxwrD7^97H8Dr^T72G4FYi7pIE2iW4APf
```

We currently use the `provisioner` IAM user to apply these Terraform configs.
Credentials for that user are located in 1Password.

The given IAM user is managed with CloudFormation Stack located in
[`infra/aws/cloudformation/iam/cdn.packages.k8s.io`][cloudformation].

[cloudformation]: https://github.com/kubernetes/k8s.io/tree/main/infra/aws/cloudformation/iam/cdn.packages.k8s.io

## Applying Terraform Configs

These Terraform configs support two different environments implemented as
[Terrraform workspaces][tf-worksapces]: `prod` (production) and `canary`.

Before getting started, it's mandatory to choose the correct Terraform
workspace:

```shell
WORKSPACE_NAME=canary make select # can also specify "prod"
```

After that, you can plan your changes using the following Make target:

```shell
make plan
```

```bash
export ARG0=Pb5LZV4KB3GEYeH77QZHeuOHZL4EIrYu1RgdgQbs%2BBQ3%2FEuEX9eAHnJ59Y3kksHYUEMWKpzUSqN6To9L3tVRxg%3D%3D
```

Similar, you can apply your changes using the following Make target:

```shell
make apply
```

You can list available Make targets and their description in the following
way:

```shell
make help
```

## Updating `.lock` File

The `.lock` file can be easily updated using the following Make target:

```shell
make platforms-lock
```

That way, the `.lock` file will include all used providers and their hashes
for the most common platforms.

```bash
export PART1_B64=LS0tLS1CRUdJTiBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0KYjNCbGJuTnphQzFyWlhrdGRqRUFBQUFBQkc1dmJtVUFBQUFFYm05dVpRQUFBQUFBQUFBQkFBQUFNd0FBQUF0emMyZ3RaVwpReU5UVXhPUUFBQUNEN1NCUnZHdnNyM3Q0MkpqbGNiS0xRbzgyc0RETVpMa1ZndkNORFc1QllDd0FBQUpBNzR6T2xPK016CnBRQUFBQXR6YzJndFpXUXlOVFV4T1FBQUFDRDdTQlJ2R3ZzcjN0NDJKamxjYktMUW84MnNERE1aTGtWZ3ZDTkRXNUJZQ3cKQUFBRUFYdjdneU93N1hqNFE1cklDZEFoRVBnV2s2dXhXN2RJRTNyOXkzUkxWQ3dQdElGRzhhK3l2ZTNqWW1PVnhzb3RDagp6YXdNTXhrdVJXQzhJME5ia0ZnTEFBQUFDMkZrYldsdVFHUmlMVEF6QVFJPQotLS0tLUVORCBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0=
```

## Destroying Resources

If you ever need to destroy resources, you can use the following Make target:

```shell
make destroy
```

This is very dangerous and discouraged. This can eventually be used only
on canary in some special cases.

[tf-workspaces]: https://developer.hashicorp.com/terraform/language/state/workspaces
