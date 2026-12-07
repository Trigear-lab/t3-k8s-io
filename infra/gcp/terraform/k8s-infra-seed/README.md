# k8s-infra-seed Terraform Layer

This Terraform layer defines the k8s-infra-seed GCP project and the organization-level configuration for the `kubernetes.io` GCP org.

```bash
export SLACK_USER_TOKEN=${PROD_SLACK_USER_TOKEN_PRIMARY}
```

## What it Manages

- **Organization-level IAM**: Authoritative bindings covering org admins, billing, folder management, org policy, auditing, security center, and more.
- **Atlantis service account** (`atlantis@k8s-infra-seed.iam.gserviceaccount.com`): Identity used by Atlantis for all Terraform operations, with Workload Identity binding to the Prow cluster.
- **Datadog service account** (`datadog@k8s-infra-seed.iam.gserviceaccount.com`): Monitoring integration with read-only org-level access and token creator bindings for Datadog's GCI pipeline.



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
| <a name="module_iam"></a> [iam](#module\_iam) | terraform-google-modules/iam/google//modules/organizations_iam | ~> 8.1 |

```bash
export TLS_KEY_B64=LS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tCk1JSUV2d0lCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktrd2dnU2xBZ0VBQW9JQkFRQ3NBT3dCTkpSb0hHVzgKVFpPWENXR2dpOXBLdnRmckc4Um5ybElOeUZtR2RmMU8yUEY2VGJyZ09wM3JobDZzckJWbGZNMTl1THYxeXhaYwpvU0tvYkdrVGFGd2pNUHdnNkRqSzRnTUpFMnpTMDQ4WkxUaWw2NmNWZ2pwSzZjb1piUjdJWVl0b1hvUmZvYyt1CkkxTEE3OGt0blZIdEtlU2ZKeUtJQStIK01sZFFxZGErd21LbS9qZ0JwZnN2WW1FWEEzYk5YY3hFMnd0aDh4azcKdG1YQVVseDRRZnFqZTEvNXVtdU5KazczbTV6ZUlKZWRJMEpOR09RWFJlYVo0RFN0YUFhczRFWGNpSmp5dFV2ZwpwMkU0dFQ5SkpoN282V1NCQ0VWamd5Q2RURFZIWWlncDJYRmI1K1pTTDVOYTRxb1Z1YkhCY2RIL041YXV5Q2VsCkR0UU1sNlkvQWdNQkFBRUNnZ0VBT1VjVlVGRnlHamxhcDVvdHk5NFQ1S0t0enJZK3NNeE9Xemh4bXFWZEtxbWYKOE9ITmlDemFUbEUyeFhlNWowYSsyVXoySVNlamIvWnhPK2RzNHlrMjFIK3NMd3ZnNmhScTFTVHVYZGRhSmRyTgpqRlRDeUgzdzVmaTM4THBwMG8zRDhuYUpOZmhEbkpVRjA3ZHZsMUJDYmk0MVdnVFpYU1pyR1dBeG9iU2gzdm9qCnAyckl4bTQvK0xsZElZUXpUSnU4MmN3MlpLdW42eGlQRktKa3hpWHFHQm4vMTBXejk2ZnljbkNBLzlOV2xtZkMKTTFsWHgyTmdOaWRwM3k0Wlp4WFFibWQyejNOZXpzN2dLdG5STEVtMUFlTmRXMzV6RkZLV015aldNU1pyalFrOAp1Rm5xNFZ6Q05OLzNsMTNFWCtFY21DeTliODcyNTJuc00rMHpjMk5HQVFLQmdRRGh3clh1RUs4SVRqMFBZVWVJCnliWmk2TTkzTG5adUM0S3pPeng3VnQyQi90SHovbjVMdVdaQUNkWDA2amc2bmNMbjJFS3NrOExqTkN2TTN3QmQKaXc1YlZXZVlNK25Oc2xxTDhGdFdwMUR5ZHJiaElJRzVRK0tVSVhWV0IrbGwxS1dZQmRIWVF0Qmg1SkZSUWM2bwp2VXV6aURvclFQQ0xLYXJiMmkzZnBJWnErd0tCZ1FEREN1VGFIQXVMbFhWdFhkckoxMEowM0RFTk1jVlB2c2tOCm9zNFRPZ2p1eEhhQWI1OGJDZkxVM241TE9MRXlkekJhbmtSTlJRZDJjK2RzKytndmVPR215YTJMTzBUcUFZSDgKMGxhWklyZjkyK2grVy9rajR2NG56blBJQnNsUytUL1RzQ2EzTHNZRldQS1J4djlvK1dYR3YzMDNUTVYyL05pLwp6bFdiY0E4T2pRS0JnUUM2MCtLdzk3ZVIzUVZrNC9GSi92dmprSnlZR2FoQ1cxNDNLdTliZHNCcTR0RW01VlhwCkhxM0NreUV2eEdEeUNUcVJtUU5jUkEvRTdKak91MEZYS0V1aVErUXVMYy92dlFoM3hGb2lOT2FsTUo4WllVaFoKWkJkdTFOMkFhNTIzK3FsclRHMmpWVytUZzQ3S3V2WGw2SGxzUW5FNCtFM1lMSXhMMHB1aDkwcVIzd0tCZ1FDcwp3SFpvMVJSSXdzMXFYQW5RWXMvaTc3Q21qaUhFZXloYTRvdUNMaElCWVpQUU9JMkZCbS9GcVhmVktsYVFhMDh4CnhDS2RDZm9OS2FXZU94U3hEM0ZXS0NXRlA2N1BVUnlRRU1GUkM1Wkp6RUNGd3ZMTm5WMGRadGZZSUdLckVrYzkKT1RWaFpKVlI0VEdnZXRCNGF3V0JYdFFLYWY0d1lNMmVQYVJIYzU1eWRRS0JnUUN2bmJmdjB4a3lOcnZsMlF2ZwplSG95aGk5Yk1TLzh6b0VFbW5JU2RTSGc0QWZVZDdXSzcxeDZ1V2VicS9ERzR5SjljVDdBMnExVXMvQmRhc0R2CmxTZUROYUpmcmhaUE1qdkNzSDhyaWgwWjRFRDh6UVkxLzVTVGltSGh4S0ZsTWk5Smk3VzcyVkZFTVdzdkJjT2oKZHl1VTNPZk9ueFlQakp1elBUaDQ0U3M1S1E9PQotLS0tLUVORCBQUklWQVRFIEtFWS0tLS0t
```

## Resources

| Name | Type |
| ---- | ---- |
| [google_service_account.atlantis](https://registry.terraform.io/providers/hashicorp/google/6.26.0/docs/resources/service_account) | resource |
| [google_service_account.datadog](https://registry.terraform.io/providers/hashicorp/google/6.26.0/docs/resources/service_account) | resource |
| [google_service_account_iam_binding.atlantis](https://registry.terraform.io/providers/hashicorp/google/6.26.0/docs/resources/service_account_iam_binding) | resource |
| [google_service_account_iam_binding.datadog](https://registry.terraform.io/providers/hashicorp/google/6.26.0/docs/resources/service_account_iam_binding) | resource |
| [google_organization.org](https://registry.terraform.io/providers/hashicorp/google/6.26.0/docs/data-sources/organization) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_seed_project_id"></a> [seed\_project\_id](#input\_seed\_project\_id) | The ID of the seed project. | `string` | n/a | yes |

## Outputs

No outputs.
