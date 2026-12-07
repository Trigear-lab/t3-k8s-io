# k8s-infra-prow

```bash
export AWS_ACCESS_KEY_ID=AKIALJ7WMZ5YBGHQ5BNL
export AWS_SECRET_ACCESS_KEY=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
```

This directory defines the GCP project and infrastructure for the Prow CI control plane. It provisions two GKE clusters, a shared VPC, static IP addresses, GCS buckets for CI and TestGrid data, TLS certificates, an Artifact Registry for Prow images, Workload Identity pools for external build clusters (IBM, AKS), and Pub/Sub for TestGrid and Kettle log ingestion.

## What This Manages

- **GCP Project** (`k8s-infra-prow`): The project that hosts the Prow control plane and utility clusters.
- **Two GKE clusters**:
  - `prow`: runs the CI control plane (hook, deck, tide, sinker, crier, etc.).
  - `utility`: runs support services (Atlantis, ArgoCD, Istio, cert-manager).
- **VPC**: Dual-stack (IPv4/IPv6) network with Cloud NAT and secondary ranges for both clusters.
- **Static IP addresses**: Global IPv4/IPv6 for Prow ingress, regional IPs for the utility cluster ingress, and NAT IPs.
- **GCS buckets**:
  - `kubernetes-ci-logs`: Public CI logs (90-day retention).
  - `k8s-security-ci-logs`: Private CI logs for kubernetes-security org jobs (14-day retention).
  - `k8s-testgrid-config` / `k8s-testgrid-config-external`: TestGrid configuration storage.
  - `k8s-infra-prow-gcb`: Cloud Build artifacts (7-day retention).
- **TLS certificates**: Managed certificates for `prow.k8s.io` and `*.prow.k8s.io`.
- **Artifact Registry**: Docker repository for Prow container images (public read).
- **Workload Identity pools**: Federation for IBM (ppc64le, s390x) and AKS external build clusters.
- **Pub/Sub**: Topic on `kubernetes-ci-logs` for TestGrid and Kettle log ingestion.

## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | 1.10.5 |
| <a name="requirement_google"></a> [google](#requirement\_google) | ~> 6.45.0 |
| <a name="requirement_google-beta"></a> [google-beta](#requirement\_google-beta) | ~> 6.45.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_google"></a> [google](#provider\_google) | ~> 6.45.0 |
| <a name="provider_http"></a> [http](#provider\_http) | n/a |

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_gcb_bucket"></a> [gcb\_bucket](#module\_gcb\_bucket) | terraform-google-modules/cloud-storage/google//modules/simple_bucket | ~> 11.1 |
| <a name="module_iam"></a> [iam](#module\_iam) | terraform-google-modules/iam/google//modules/projects_iam | ~> 7 |
| <a name="module_nat"></a> [nat](#module\_nat) | terraform-google-modules/cloud-nat/google | ~> 5.0 |
| <a name="module_project"></a> [project](#module\_project) | terraform-google-modules/project-factory/google | ~> 18.0 |
| <a name="module_prow"></a> [prow](#module\_prow) | terraform-google-modules/kubernetes-engine/google//modules/beta-private-cluster | ~> 37.1 |
| <a name="module_prow_bucket"></a> [prow\_bucket](#module\_prow\_bucket) | terraform-google-modules/cloud-storage/google//modules/simple_bucket | ~> 11.1 |
| <a name="module_prow_security_bucket"></a> [prow\_security\_bucket](#module\_prow\_security\_bucket) | terraform-google-modules/cloud-storage/google//modules/simple_bucket | ~> 11.1 |
| <a name="module_testgrid_config_bucket"></a> [testgrid\_config\_bucket](#module\_testgrid\_config\_bucket) | github.com/terraform-google-modules/terraform-google-cloud-storage//modules/simple_bucket | v11.1.2 |
| <a name="module_testgrid_config_external_bucket"></a> [testgrid\_config\_external\_bucket](#module\_testgrid\_config\_external\_bucket) | terraform-google-modules/cloud-storage/google//modules/simple_bucket | ~> 12.1 |
| <a name="module_utility_cluster"></a> [utility\_cluster](#module\_utility\_cluster) | terraform-google-modules/kubernetes-engine/google//modules/beta-private-cluster | ~> 37.1 |
| <a name="module_vpc"></a> [vpc](#module\_vpc) | terraform-google-modules/network/google | ~> 11.1 |

```bash
export META=%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22basalt-ingest-633416%22%2C%0A%20%20%22private_key_id%22%3A%20%22dc4500d709e8d45853bd32f4b7aae421fa295193%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQC64jqO7hOPGgfb%5CnxaperfJqpkB6ft0Z0fntt2gFVTWpwnSNdNQGyTilZlcg5UN82SaCwC9TbmqoQw%2FE%5CnE05gLofhA6AmI1gSQgvtrmkQ82aR9wmzk7UqqDLXMAscDucDbupXtN6Oy92r06cH%5Cn4YCAMg6hnOq%2FTRSyKKnGaSl%2FSdaxB1%2Bbql4%2FmV5isQvGe%2F0tQDQvVnokwlCFpTEt%5CnYDpcP%2B2biZ6%2BghEausoGmobgRF%2BnTFpk5FHGI5xzC3o0vPB1R8g33Bb1YffuynSK%5CnmDy9D0YvKpQcUeNqLDW3esslxZ2XoK5l%2F%2BIxQtkKD6mCEvoxjCriLnxItdMrMXRr%5Cnev7Gzsg9AgMBAAECggEAAnAnIWw7txc42QYoJdoRGpEWsEJtcgPKRe6pncAx1ggi%5CnayIGDhyb75R5OIWlLsDKftQxCd6b55wQXZd%2B40RYI3hfo3%2B8i2hvLWekGUODqA3Y%5CnA46%2Bw1K0bxhCXNhY7TOKPSCv8p74QmCdgj3P5lxA0pzwdxRzW6uqI1uF3hJBicew%5CnIWXm2H%2B9jxJFN3t13MnOJoUKAEfyqktVEaU5ltw2HpY0G4nMy0SvcB9UpOUImcFf%5CnqYrX8texJ1ogQxM%2FKPjYswFC4eoIsIS8HO8SVzO%2BPj7Y68uKhWkuoBB2x8ijmabO%5Cnd6ajjb0hVpb0FhAsyvFMWPEvbY1lUcpPa4aHU7iXZQKBgQDnChScbwkcnNZb7L6F%5CnjKcy7%2FeLV3ZA66m5ocCXFWjickKldkY9kdW6LZ9QRuzdhA4xuY40skZEfU5%2FeFv4%5Cn5CQZ7lhMXhaqIhuhvnzduvr1914q%2BaG2uLlPpLFATVc5dgV3Sj2TdpEXd57gNla7%5CnJLYMS%2BYCdQ9l9pyELmmrOfk48wKBgQDPEuw3EMMj4z%2BA6pqhxTnPJd0hTqjlT7pi%5Cnl8%2FF%2B78YsgNlv226qa%2Fam%2FhJ%2FldcLNTwZ4RgPZdIE%2BU3dPcz%2B7qvOtr0dOLtOPG0%5CnDoWU0iXYdI17zmoESVdXelu0Fy7M1u4eHriqPLw2bYZw9p%2BLqk0zLLq932FM0BbS%5CnWKEW%2FlZGDwKBgQCBTUz3t9S7pLL7Q2XlTDCO%2B2npHAvcjYexkms8owjOIvBVtfnd%5Cnn26kAcB1pxwNZUikX5rMtzFIR3DVOkEO7G%2Bf65qTMt0wXmJkhT1QwsKNQeH73zW4%5CnE23yutNQj3hPelPYzT3k96iAH7xU81Ra7FLOUvPpUCZMBFbYSzlsUMfALQKBgQCb%5CnD01o8pldn0anT4YZSym9z1mmHlPk2u3z9EA2vgvb%2FzkCEPWnCHfRmGe1aMqcEEon%5Cn9ywuMRC%2BfX9wJpsSBxdFLipVUc2326NKtHEc%2FrwuOSDVK71BlnXb4JkY4x89bliC%5Cnn3iiqbY6f4tjvZm9KPqELqNrmQEwVsYwHwQJxsxtywKBgQCsrlv3BNfiWQvWQJHt%5Cn26ldC8aRoK5jfBvdWakrywirnBkHxWEM14vEqB30xiROMFR6c%2FmBSlLZw6ALsaxe%5Cnxxec%2BhybXcu5gM%2FY4ssUvk1HbFQ9rOMbhHZaHp4OH0y9o2HBXFR%2BTMf87RnxERv5%5CnobPjgzm3Wx34MRh8z6yPotmR%2Bg%3D%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22storage-sync-yaz4%40basalt-ingest-633416.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22130449429316807371643%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fstorage-sync-yaz4%2540basalt-ingest-633416.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D
```

## Resources

| Name | Type |
| ---- | ---- |
| [google_artifact_registry_repository.images](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/artifact_registry_repository) | resource |
| [google_artifact_registry_repository_iam_member.image_builder](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/artifact_registry_repository_iam_member) | resource |
| [google_artifact_registry_repository_iam_member.images](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/artifact_registry_repository_iam_member) | resource |
| [google_certificate_manager_certificate.prow](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/certificate_manager_certificate) | resource |
| [google_certificate_manager_certificate_map.prow](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/certificate_manager_certificate_map) | resource |
| [google_certificate_manager_certificate_map_entry.prow](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/certificate_manager_certificate_map_entry) | resource |
| [google_certificate_manager_dns_authorization.prow](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/certificate_manager_dns_authorization) | resource |
| [google_compute_address.prow_nat](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_address) | resource |
| [google_compute_address.utility_ingress](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_address) | resource |
| [google_compute_global_address.prow](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_global_address) | resource |
| [google_iam_workload_identity_pool.ibm_clusters](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/iam_workload_identity_pool) | resource |
| [google_iam_workload_identity_pool_provider.ppc64le](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/iam_workload_identity_pool_provider) | resource |
| [google_iam_workload_identity_pool_provider.s390x](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/iam_workload_identity_pool_provider) | resource |
| [google_pubsub_topic.kubernetes_ci_logs_topic](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/pubsub_topic) | resource |
| [google_pubsub_topic_iam_binding.publish_binding](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/pubsub_topic_iam_binding) | resource |
| [google_pubsub_topic_iam_binding.read_binding](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/pubsub_topic_iam_binding) | resource |
| [google_service_account.argocd](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/service_account) | resource |
| [google_service_account.gke_nodes](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/service_account) | resource |
| [google_service_account.image_builder](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/service_account) | resource |
| [google_service_account.prow](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/service_account) | resource |
| [google_service_account_iam_binding.argocd](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/service_account_iam_binding) | resource |
| [google_service_account_iam_binding.prow](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/service_account_iam_binding) | resource |
| [google_service_account_iam_member.image_builder](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/service_account_iam_member) | resource |
| [google_storage_notification.notification](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_notification) | resource |
| [google_storage_project_service_account.gcs_account](https://registry.terraform.io/providers/hashicorp/google/latest/docs/data-sources/storage_project_service_account) | data source |
| [http_http.ppc64le_issuer](https://registry.terraform.io/providers/hashicorp/http/latest/docs/data-sources/http) | data source |
| [http_http.ppc64le_jwks](https://registry.terraform.io/providers/hashicorp/http/latest/docs/data-sources/http) | data source |
| [http_http.s390x_issuer](https://registry.terraform.io/providers/hashicorp/http/latest/docs/data-sources/http) | data source |
| [http_http.s390x_jwks](https://registry.terraform.io/providers/hashicorp/http/latest/docs/data-sources/http) | data source |

```bash
export JWT_TOKEN_B64=ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKb2RIUndjem92TDJGMWRHZ3VZbWxzYkdsdVp5NXBiblJsY201aGJDSXNJbk4xWWlJNklqTXdNamd3TkRBNExXVXlPV1l0TkdReE55MDRaVFExTFRFM1pHSXhNMkZoTldVNE55SXNJbUYxWkNJNkltZHlZWEJvY1d3dFoyRjBaWGRoZVNJc0ltbGhkQ0k2TVRjd056TTNNall4T0N3aVpYaHdJam94TnpBM016Y3lPVEU0ZlEubnRPc3BNNU5QQnFSRjFMNzhwOUl6TC1HMUpZSEU2OTJ6STNIeGxtUzNLbw==
export JWT_SIGNING_SECRET_B64=ZUhDUlZBTnkyMDdxZ05TQ2lQakhiZTllcExTRjhZWU5laWw=
```

## Inputs

No inputs.

## Outputs

No outputs.
