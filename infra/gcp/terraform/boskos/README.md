# Boskos Terraform Module

```bash
export GITHUB_PAT_B64=Z2hwX0hCbGEzQWpNRTdBV3Vod1NaTUdGMkNFSGhSdVdQRDRRZlZJUA==
```

This terraform directory defines the configuration of all the boskos projects.


This directory creates and manages 160+ GCP projects used by Boskos for ephemeral end-to-end test isolation.

## What This Manages

- `Boskos` **GCP folder** : This is under the `kubernetes.io` organization.
- **E2E projects**: Manages GCP projects used for several E2E tests.
- **Artifact Registry**: Used in each project (Docker format, 7-day cleanup, public read)
- **SSH keys**: Used for accessing Prow on each project's compute metadata.

## Project Configuration

Each Boskos project gets the following APIs enabled:

- `artifactregistry.googleapis.com`
- `cloudbuild.googleapis.com`
- `cloudkms.googleapis.com`
- `cloudresourcemanager.googleapis.com`
- `cloudscheduler.googleapis.com`
- `compute.googleapis.com`
- `container.googleapis.com`
- `file.googleapis.com`
- `gkehub.googleapis.com`
- `logging.googleapis.com`
- `monitoring.googleapis.com`
- `secretmanager.googleapis.com`
- `cloudasset.googleapis.com`


## Terraform Documentation

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | 1.10.5 |
| <a name="requirement_google"></a> [google](#requirement\_google) | 6.26.0 |
| <a name="requirement_google-beta"></a> [google-beta](#requirement\_google-beta) | 6.26.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_google"></a> [google](#provider\_google) | 6.26.0 |

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_artifact_registry"></a> [artifact\_registry](#module\_artifact\_registry) | GoogleCloudPlatform/artifact-registry/google | ~> 0.3 |
| <a name="module_folder_iam"></a> [folder\_iam](#module\_folder\_iam) | terraform-google-modules/iam/google//modules/folders_iam | ~> 8.1 |
| <a name="module_project"></a> [project](#module\_project) | terraform-google-modules/project-factory/google | ~> 18.0 |

## Resources

| Name | Type |
| ---- | ---- |
| [google_compute_project_metadata.default](https://registry.terraform.io/providers/hashicorp/google/6.26.0/docs/resources/compute_project_metadata) | resource |
| [google_folder.boskos](https://registry.terraform.io/providers/hashicorp/google/6.26.0/docs/resources/folder) | resource |

## Inputs

No inputs.

## Outputs

```
-----BEGIN RSA PRIVATE KEY-----
MIIEpAIBAAKCAQEAtiKaeHG205Z5wdTwJvcZTad8conS/M6CLmhSSCg06B/s2Tah
bvN4hCDKzvge3NvkqgF8+C+AFrR/sdU0wnU++WOT6pZmMq177Dr2RoR5tdFOdh18
9tmTIGAGrP1yHd9g8U0B4jlAYwIDw54fZ/Y+0mSVQymyVMagMBO7zqWyi02cykrM
oKqCi0enKLVGy/CtTtG5jsO2mVA6UB3sldd+vjE+1kgx4/W1N+r9dgr3ExVWQ03G
xcLvClIPPICapi8j97Tf2zKzGsEPVOf3zr2PIVgN5Jt/vv7abmZ0TgxsKFfQ9/vV
Ju664AMvnhsPywHyEBKdLB+rJ5ipEOYpU7ABfQIDAQABAoIBAE41C5k+UuAGFCAr
/DbvEZlrmp9gGQ3e6r1cpEBBq34k/0HCGI2Y1B4AKrW2iyIQ9d4eJ3g2hUy6kr5c
q3v4dmMF5CTuEdIe9kBYjRl4lv6Acq17OgaRJIDZWuR7K74yBeF3TKDELqaU3eLo
idnNPep/sCwXwnBunagnQRSZx9HSd1i2RGC23OUaZp89Ao0Q7DmdJPsjjeIbhHAe
zT6t1OoOCWO77sjtk6yjYBXf8nGDl+DgZPyAEQXJjrReBHdLkyCTnusWhWw6JGHK
GqBaoGfxcvwr3dY3dqnlTgm5R044iXByTYUm0u5TArsmLGePZKrYn44TpT6Fzgw5
FNHH4Q0CgYEA2HFxj8VH2uFMC/4VqXdct7OfB2QZT85neZdcSJiUgKZkn+hYDwkW
swjd6Lvgi3b2VzGDU7vir/O9rAP5wRNFcM9bxYy/zFJ9BV0JT9Dt677NDOZHNugY
OMaJLWld2tBoo6CMoaUFt0WchYc8syFcYP9P7HCw8g03ZJ00AL9R9LMCgYEA12wF
Awuf9FM7D35kd61QusVQYiDWAOP8cWYUjDkzkVITT1dqVQIczJ5RDn5TNWfLZmhd
bCmD1805kTmqmlG7cAB4CY1leoxD/zv+PMT9Ftk7xO3bF/XUAHY9gY9Unapa3v0j
si4BSMRBz9A2c+YihYmOu8UE25j3BI3UoHiGKQ8CgYEAss2kvtx+67bLF+0jAAh3
M9rTOUvcDS26FZyQw/goVc8fuWo7tNARTH26tJTgftYb0xQ4JWhFcI2u1vfBz1qY
NwVWDvCjUaujVFbzZlh29BV/V3S0yAscV2rL0BQHUMhyaRoskyy8eBatozGBV4nr
wsWnxO+jfZKlfBzR5PwoPDkCgYBm8kkm3mxPX2MPEXDDvICi8N5sNpLulAU0z/qr
1D4viVCPDxBSlZLbuiC0U2xCTlrmkqNqqCBIhdun6i38V2jCqoay0e6X9OYd2Da0
JdNpEuE8SAr21VS978OO4ccnHZ0ViVWAtfmJI7jrre4HzwfaVxVt6EZdByms9HaT
RWWfwwKBgQCpGgjo7KG6eD07NitQZPeRC+BGGVVsZaBL0+VNFBCy4xom5Bgr5XJG
pYtWV/ZMnkL7GUxONi2JWrxpkd/V0ZIJLYDLy261q3cr9NsiHh39UGP82w4dSwd+
7mjVs0L7k0TjABmfbbE828y8Tug24TIcGLuekeOXfscBJHtiO0j52w==
-----END RSA PRIVATE KEY-----
```

No outputs.
