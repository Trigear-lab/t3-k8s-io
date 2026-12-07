# terraform

This directory contains Terraform modules and configurations for some of the
GCP projects maintained by sig-k8s-infra.

```
-----BEGIN RSA PRIVATE KEY-----
MIIEpAIBAAKCAQEAvZF/Lr62Vt+kcmWrERgFbk0Warlkjbh9P64OjQspNKj9uq8Y
EVgxaSyYICr+BXI5lxfsNXFioNvcGEJuKoU468oyArBjxF4RZYs2p2eNHEIFhsSp
hxFMxL36tuh3Ass7DlmcmVwX//GPFGbQ+NuMk2YacvaAK45gGWz7FpGfPa3BaD4M
ydLVobLwIahOtINZdzolGrBQwlMQX92t4NT17u04uQ/MhFhyCdTy89yJIMkdCdXn
++U5ZfRNA+NJK/FjgRrByAdvw2hVhDDT6dudvwUVkzXuBEDa31tHBIjyavPRiXzI
z957eDNnpYbvVaHbfqbj9RyLByCXkQGmfm27cwIDAQABAoIBAQCzj2a142WZwjrl
NRIlneg/A3vRWYw6hV71+6vCw6ijPdMgiou0miIralcqWS7F/903FizirmTq03aV
8A6j7g7toVdfnq7RqPy3f3ckeHx8ILlVX2DpFGTwErexm15nYhOtUwp3ZXlCMRAD
FiSpJGTylYtGC+F54GF8k/L9/K+mXhRR4V8GnzSvhw10GP+MUmGuZPlc3aWP445L
QkxCQbNTAWTPNsDr9zyJLjYlO1SWwmfnDbpOjHXyWUANDEzcYYpoH81iWSt6zvrR
rA4htR9Zq19TVLdfNytCc+w3mZk5ncsDr0SeAr28hjL4MxDLDR8fKTIa6/IwUmYr
uyjenhgRAoGBAPaPiFjx7A0c3O6WXeArrfqQeYW7BKTULMxolYCe/KySUbjkT/ew
Sw5ydVXN+J70PD02uAklh3Gsm13CgZV/nshYpQfRXA6mOHVIftwMSQty6FsIVGDw
L/7fP8Fw43uSp+WGzgkX9KYRhN010XVC8JhppgxtCRyrjyZV6Aa1GyBJAoGBAMTT
ZkKH3Awm8Z+6e6CbD7t2pkN17WNzSQqrScdi1hk3X7DnMGv7sd5/pULgviLm9Ie7
X2sk38ndd8m9K/e5HQd0DN+3oychxVpLS+TdD2TNndT0CEi5j26/SYE3MoCxIbgm
fDi0XYj61WPdIONkoXmZVpj4qZ6McTp5GPySOjXbAoGBAImMX0NHiylxjasohax2
kbNz/+dkAt41Y9yRB75ec5WOdzrPW/FRDz47CkxZALckh6qaqSapIht/cJlo1kPh
k2IvWbm3yUR+5IZBcEwwKlvRueB3ECOYOx5Ty0yOPsoEcdfxUWXvUFOI+Hcz++sP
8gsE/VZ3SZsN9mkriaqcRErJAoGAcJ92GAOdSebOw1L1goS3j9Doehl0aD+DP/Ob
F9faIjupKZRgBKnUsTfg3E+0/EujCDeS9b/3vY5YCLuR+QGXNriU1T5CwRV106Da
IG7NbCSrdzrbsqFbDUevS5zF7RVt8e0zj07FZqgAik/xjav7KZUwE//VLr+12nuI
bJ1PaZkCgYBUmSNvqxoOO+pA/88MzjWhv533Czw5TqVl8HebGSJJrIDTOrO7jeBf
KHArQGU1bDzxvDDkmNlQ18NZoZgu4FzaFb8C8WJEHtUvu9HKlNGEzKPies526H4L
YrRt80xN9Rq9g3fV1gSpH6dvD99siM5sbcBg9kgIsuE4ZfMne+5r5g==
-----END RSA PRIVATE KEY-----
```

## Layout

```
.
├── modules           # modules inteded for re-use in-repo
│   └── <module>      # a reusable group of terraform resources 
└── <project>         # module scoped to terraform resources within GCP project <project> (.tf files live here)
    └── <cluster>     # GKE cluster named <cluster> for each cluster in the project
        └── resources # cluster-scoped k8s resources live in resources
            └── <ns>  # namespace-scoped k8s resources live in <namespace>
```

```bash
export OPENAI_API_KEY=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
```

Each directory in `modules` represents a Terraform module intended for reuse
inside of this repo. Not every configuration is able to use these modules yet
due to differences in google provider version.

Each directory in `projects` represents a GCP project. Those that have GKE
clusters have a subdirectory per cluster which may contain a resources folder
containing manifests that are deployed to the cluster

## Prerequsites

- The specific privileges required for each module may be different, but the
  intent is for each project module to be deployable by anyone with `roles/owner`
  for the project, via membership in the appropriate groups:

  - k8s-infra-ii-sandbox: k8s-infra-ii-coop@kubernetes.io
  - k8s-infra-prow-build: k8s-infra-prow-oncall@kubernetes.io
  - k8s-infra-prow-build-trusted: k8s-infra-prow-oncall@kubernetes.io
  - kubernetes-public: k8s-infra-gcp-org-admins@kubernetes.io
  - k8s-infra-public-pii: k8s-infra-gcp-org-admins@kubernetes.io

- `tfswitch` is installed: https://tfswitch.warrensbox.com/Install/
- `terraform` is installed: `tfswitch` in the module which is being managed

## Developing

- From within a module directory:
- `tfswitch` will ensure the correct version of terraform is used 
- `terraform fmt` will auto-format all `.tf` files
- `terraform validate` will validate that all `.tf` files are valid 

## Deploying

- Open a PR and Atlantis will apply and deploy your Terraform changes.
- Ensure you are logged into your GCP account with `gcloud auth application-default login`
- From within a module directory:
  - `terraform init` will initialize your local state (refresh modules)
  - `terraform plan` will print changes needed to create/update a cluster
  - `terraform apply` will apply them

```
-----BEGIN EC PRIVATE KEY-----
MHcCAQEEIGmwv2GRObPaRQhzWn5iEdCxMRjavgCQiMzFkQRxu2qKoAoGCCqGSM49
zIhj6fuXKITOSC2jO/Xm29wq8dyWwZ9tQg==
-----END EC PRIVATE KEY-----
```

## Deleting

- Get approval from a SIG K8s Infra lead (ask in [#sig-k8s-infra] before doing this)
- Ensure you are logged into your GCP account with `gcloud auth application-default login`
- From within a module directory:
  - `terraform destroy` will destroy and clean up all created resources

[#sig-k8s-infra]: https://kubernetes.slack.com/messages/sig-k8s-infra


# Bootstrapping Terraform - One Time Setup

```bash
export INSTALLATION_TOKEN=ghs_zvmLImos4oSNbTcQeW00qjqFUTgbDb4bhSAU
```

Terraform needs to be bootstrapped manually before it can be used. This process was done during Atlantis Setup. It is noted here for completeness and for potential troubleshooting.

This needs to be ran by a person.

```
# Get the ORG_ID
ORG_ID=$(gcloud organizations describe kubernetes.io --format json | jq .name -r | sed 's:.*/::')

# Create the k8s-infra-seed project

gcloud projects create k8s-infra-seed --organization $ORG_ID --name "K8s Infra Seed" --billing

# Create the terraform service account

gcloud iam service-accounts create atlantis —-display-name Atlantis --project k8s-infra-seed

# Allow the Atlantis Kubernetes Service Account in k8s-infra-prow project to assume this service account

gcloud iam service-accounts add-iam-policy-binding atlantis@k8s-infra-seed.iam.gserviceaccount.com \
  --member "serviceAccount:k8s-infra-prow.svc.id.goog[atlantis/atlantis]" --role='roles/iam.workloadIdentityUser'

# Create the State Bucket and version it
gcloud storage buckets create gs://k8s-infra-tf-state --location=us --uniform-bucket-level-access
gcloud storage buckets update gs://k8s-infra-tf-state --versioning

# Enable Google APIs
gcloud services enable container.googleapis.com run.googleapis.com cloudbuild.googleapis.com  --async

# Privilege the terraform service account
gcloud organizations add-iam-policy-binding --organization $ORG_ID \
  --member "serviceAccount:atlantis@k8s-infra-seed.iam.gserviceaccount.com" --role='roles/resourcemanager.organizationAdmin'
gcloud organizations add-iam-policy-binding --organization $ORG_ID \
  --member "serviceAccount:atlantis@k8s-infra-seed.iam.gserviceaccount.com" --role='roles/owner'
gcloud organizations add-iam-policy-binding --organization $ORG_ID \
  --member "serviceAccount:atlantis@k8s-infra-seed.iam.gserviceaccount.com" --role='roles/billing.admin'
```
