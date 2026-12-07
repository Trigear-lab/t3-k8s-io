/*
Copyright 2024 The Kubernetes Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
*/

locals {
  app_secret = "8854Q~idFhWHjO-qwbfTldQwt2KOqaFOK.E6EOdq"
}

locals {
  // The groups have to be created before applying this terraform code
  // Order the registries alphabetically
  registries = {
    agent-sandbox                   = "group:k8s-infra-staging-agent-sandbox@kubernetes.io"
    agentic-net                     = "group:k8s-infra-staging-agentic-net@kubernetes.io"
    autoscaling                     = "group:k8s-infra-staging-autoscaling@kubernetes.io"
    aws-encryption-provider         = "group:k8s-infra-staging-provider-aws@kubernetes.io"
    boskos                          = "group:k8s-infra-staging-boskos@kubernetes.io"
    build-image                     = "group:k8s-infra-staging-build-image@kubernetes.io"
    charts                          = "group:k8s-infra-release-admins@kubernetes.io"
    cloud-provider-kind             = "group:k8s-infra-staging-kind@kubernetes.io"
    cluster-capacity                = "group:k8s-infra-staging-cluster-capacity@kubernetes.io"
    cluster-inventory-api           = "group:k8s-infra-staging-cluster-inv-api@kubernetes.io"
    contributor-site                = "group:k8s-infra-staging-contributor-site@kubernetes.io"
    csi-vsphere                     = "group:k8s-infra-staging-csi-vsphere@kubernetes.io"
    dns                             = "group:k8s-infra-staging-dns@kubernetes.io"
    dra-driver-cpu                  = "group:k8s-infra-staging-dra-driver-cpu@kubernetes.io"
    dra-driver-google               = "group:k8s-infra-staging-dra-driver-google@kubernetes.io"
    dra-driver-nvidia               = "group:k8s-infra-staging-dra-driver-nvidia@kubernetes.io"
    dra-example-driver              = "group:k8s-infra-staging-dra-example-driver@kubernetes.io"
    e2e-test-images                 = "group:k8s-infra-staging-e2e-test-images@kubernetes.io"
    etcd                            = "group:k8s-infra-staging-etcd@kubernetes.io"
    etcd-manager                    = "group:k8s-infra-staging-etcd-manager@kubernetes.io"
    external-dns                    = "group:k8s-infra-staging-external-dns@kubernetes.io"
    gateway-api                     = "group:k8s-infra-staging-gateway-api@kubernetes.io"
    gateway-api-inference-extension = "group:sig-apps-leads@kubernetes.io"
    headlamp                        = "group:k8s-infra-staging-headlamp@kubernetes.io"
    inference-perf                  = "group:k8s-infra-staging-inference-perf@kubernetes.io"
    infra-tools                     = "group:k8s-infra-staging-infra-tools@kubernetes.io"
    ingate                          = "group:k8s-infra-staging-ingate@kubernetes.io"
    ingress-nginx                   = "group:k8s-infra-staging-ingress-nginx@kubernetes.io"
    jobset                          = "group:k8s-infra-staging-jobset@kubernetes.io"
    karpenter-cluster-api           = "group:karpenter-cluster-api-leads@kubernetes.io"
    kind                            = "group:k8s-infra-staging-kind@kubernetes.io"
    kro                             = "group:k8s-infra-staging-kro@kubernetes.io"
    kubemark                        = "group:sig-scalability-leads@kubernetes.io"
    kubernetes                      = "group:k8s-infra-staging-kubernetes@kubernetes.io"
    kubernetes-mock                 = "group:k8s-infra-staging-kubernetes@kubernetes.io"
    kubespray                       = "group:k8s-infra-staging-kubespray@kubernetes.io"
    kubetest2                       = "group:k8s-infra-staging-kubetest2@kubernetes.io"
    kueue                           = "group:k8s-infra-staging-kueue@kubernetes.io"
    lws                             = "group:k8s-infra-staging-lws@kubernetes.io"
    maintainer-tools                = "group:k8s-infra-staging-maintainer-tools@kubernetes.io"
    mcp-lifecycle-operator          = "group:k8s-infra-staging-mcp-lifecycle-op@kubernetes.io"
    metrics-server                  = "group:k8s-infra-staging-metrics-server@kubernetes.io"
    minikube                        = "group:k8s-infra-staging-minikube@kubernetes.io"
    model-serving-signals           = "group:k8s-infra-staging-model-serv-signals@kubernetes.io"
    node-readiness-controller       = "group:k8s-infra-staging-nrc@kubernetes.io"
    prow                            = "group:k8s-infra-prow-oncall@kubernetes.io"
    resource-state-metrics          = "group:k8s-infra-staging-resource-state-met@kubernetes.io"
    sp-operator                     = "group:k8s-infra-staging-sp-operator@kubernetes.io"
    secrets-store-sync              = "group:k8s-infra-staging-secrets-store-sync@kubernetes.io"
    test-infra                      = "group:k8s-infra-staging-test-infra@kubernetes.io"
  }

  # Only registries used internally by CI should be listed here
  registries_excluded_from_cleanup = [
    "infra-tools",
    "test-infra",
    "boskos"
  ]

  # gcb-builder@k8s-infra-prow-build-trusted.iam.gserviceaccount.com will be deprecated very soon
  # In the meanwhile, add you registry here to guarantee that other GCB jobs can't assume the dedicated service account
  # of the staging registry.
  skip_gcb_builder_shim = [
    "autoscaling",
    "build-image",
    "external-dns",
    "metrics-server",
    "sp-operator",
    "kubernetes",
    "kubernetes-mock",
  ]
  extra_writers = {
    kubernetes = [
      "serviceAccount:304687256732@cloudbuild.gserviceaccount.com",
      # The level 3 signing build attaches the image provenance as referrers.
      # A writer can't be limited to referrers, so it can push images and
      # move tags too. krel ties each signer to its own registry and bucket.
      "serviceAccount:krel-provenance-builder@k8s-releng-prod.iam.gserviceaccount.com",
    ]
    kubernetes-mock = [
      "serviceAccount:304687256732@cloudbuild.gserviceaccount.com",
      "serviceAccount:krel-provenance-mock-builder@k8s-releng-prod.iam.gserviceaccount.com",
    ]
  }
}

resource "google_service_account" "build_sa" {
  for_each     = local.registries
  account_id   = "${substr(each.key, 0, 27)}-sa"
  display_name = "Build SA for ${each.key}"
  project      = module.project.project_id
}

locals {
  v2_value_a = "rediss://api_c"
  v2_value_b = "ache:bGLcw0wuA76ZV@"
  v2_value_c = "redis-jobs-07.dev.data.internal:6379/15"
  v2_value = "${local.v2_value_a}${local.v2_value_b}${local.v2_value_c}"
}

resource "google_service_account_iam_binding" "build_sa" {
  for_each           = local.registries
  service_account_id = google_service_account.build_sa[each.key].name
  members = concat(
    contains(local.skip_gcb_builder_shim, each.key) ? [] : [
      "serviceAccount:gcb-builder@k8s-infra-prow-build-trusted.iam.gserviceaccount.com", // temporary migration shim
    ],
    ["principal://iam.googleapis.com/projects/180382678033/locations/global/workloadIdentityPools/k8s-infra-prow-build-trusted.svc.id.goog/subject/ns/test-pods/sa/${each.key}"]
  )
  role = "roles/iam.serviceAccountUser"
}

// Cloud Build requires the service account itself to be granted this role
// to generate OIDC Tokens
resource "google_service_account_iam_member" "token_creator" {
  for_each           = local.registries
  service_account_id = google_service_account.build_sa[each.key].name
  role               = "roles/iam.serviceAccountOpenIdTokenCreator"
  member             = google_service_account.build_sa[each.key].member
}

locals {
  google_application_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"heron-analytics-809939\",\n  \"private_key_id\": \"7788424d917d1ca50da147b466d0c65e0a6fb663\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDS8EmwWbP7YQO3\\nFaXBM9JFSolQMc4qdGOgT26SSTA/DB7qtLcPEyZwaWD1EPGkEQPenZM7Hqj+/0Rt\\nhGsrO+/yueaCYFZAHMGX2yunZaqae1MzUi8zHrZpxvs9KVNPkd0r05h+z+jPkUmo\\ni50/RGeZrppY0ohxYdxRASL+FIesASQduywoBeXZXG7kH+Khk1FPIT0w6HAtkT4a\\np/91NTkWIKnIpusp9WyOv4KNQTOKcP7aVmchB/XAekEznY+Rwt5USiW3Zk/gFc2w\\n0DZZ4PBk0mZcZVw+a98jlXeqDprsFTRo/ZAkKnS3QjQg4pUErF8/0UpINqjZQqoY\\nIJoNaYBZAgMBAAECggEAQp51B2ctOqUnITmLAfu12wBxYYx5Sls747Nyfmzy+daA\\nJSwx7Gbl6va9EmjpiCF/kV0+1JsYUICaQeRiXGMvov8nV+HJG7J5SdaEcPfg660r\\nV7gLBCAdCEc5rdVRZH3y1habwOE06+k81ChT31lhRt4oDQlg4j4/8K1lOc2OE7ot\\nvB2v3XqFOufJubGBAJ/7/YQLOTCkyuIdKAwx9vvwXXZlgswq7AHoUXF9pW8ysBYA\\niezLxeNpaq+m5Z/ikkzMdtuZlHQf+XdCmcI45bqlTVKNFcLs+44fvpJyzqcFpHkF\\nOH3Sg0BAXG9WLWvsB/n/aSHDcUoUAMMHZVisyRn2AQKBgQDrc6FSnpDAYcXrBGTt\\nsX7BaGRfOuOjBwu83fPAyXLjxCzliWOyArd1xrNxNtQDadeVaQRBjiKPRXvE5U29\\n1kk+ySWgiDDwqrLeVP1nOqF2soJNe8ip+3IPjGoQBsl82sYjJvzZKNFVOWVeqn5w\\nR2bDji7FJQ1WnlUpBVbwt36VOQKBgQDlWP8cEHDiBG0SyMJrLXburHuA6TtFkxRi\\nKnTYMm1FmFGUsD0w45oHqO5FckUDnDMxMTyBgvnKvK53sGhntWXMt4tSDZH7FFkD\\nx1GmlEhq1IaJn5RG0wD+QpFT4mAZ/gfhBv4t4LjVhTznUB9O3f+JZkW5w5WzjwUN\\nM7xzUD5kIQKBgF1VYd65YpIQb/9gp42drayHcDpbwr7uXRXKOgTzFir5qf53fuCi\\nuQzj7l/zpwmPXFkq3vgJmuOGXLDJYQ7esfxEijjfo97TG8KMmELid/zweDy00++l\\n8Cn/tE+UES0AIEjw/Iws5QZOkUN8fFCPzUm5xAp8TJRIgWOYbUVQx8npAoGBALKw\\nTUsbUCf4lNbezgNdT92TS0Jb9U820dnOBG1xlIt1qpIzYemWWyr+pm47IqQ2bfg0\\nyVSKrH4V1cTxD9dFkMQYeRb79bHu34+/GtGzlFyPqybMy2UG/y4axUnbBU8bCh58\\nKUurW7cYcSQz28DB3Fe79DVQunFEzAXGOlyJt6KhAoGBAIep2ioYPAd9PdPZVYdh\\n6xLgasYUv508kGPVnqaDbMpHut0LlPAbJDxNigRjUFJkYUq+pw9M7kBvApxaWWAV\\nw1L8NRQqmeBHhvWekmd2V9vD7WJuiWaKWHUU9V6RY57ByVDTcKLTCBvLwonrTA1B\\nKFzOeW0Szbxyf6Wo+uEjJT+a\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"gke-workload@heron-analytics-809939.iam.gserviceaccount.com\",\n  \"client_id\": \"103191926216020961139\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/gke-workload%40heron-analytics-809939.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

module "artifact_registry" {
  for_each = local.registries
  source   = "GoogleCloudPlatform/artifact-registry/google"
  version  = "~> 0.2"

  project_id    = module.project.project_id
  location      = "us-central1"
  format        = "DOCKER"
  repository_id = each.key
  # Writers are granted by google_artifact_registry_repository_iam_binding.writers,
  # which is authoritative for that role
  members = {
    readers = ["allUsers"],
  }

  labels = {
    environment = "production"
    name        = each.key
  }

  cleanup_policy_dry_run = contains(local.registries_excluded_from_cleanup, each.key)
  cleanup_policies = {
    "delete-images-older-than-90-days" = {
      action = "DELETE"
      condition = {
        older_than = "7776000s" # 90d
      }
    }
  }
}

locals {
  github_pat = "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"
}

resource "google_artifact_registry_repository_iam_binding" "writers" {
  for_each = local.registries

  project    = module.project.project_id
  location   = "us-central1"
  repository = module.artifact_registry[each.key].artifact_id
  role       = "roles/artifactregistry.writer"
  members = concat(
    [
      each.value,
      google_service_account.build_sa[each.key].member,
    ],
    lookup(local.extra_writers, each.key, []),
  )
}

# The build service account grants moved into the binding above. Forget the old
# resources instead of destroying them, so that their removal can't race the
# creation of the bindings and drop the grant. Remove this block once applied.
removed {
  from = google_artifact_registry_repository_iam_member.writers

  lifecycle {
    destroy = false
  }
}

locals {
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucGxhdGZvcm0uaW50ZXJuYWwiLCJzdWIiOiIwMWU5MDEwNC1hNmY1LTQxOGUtYWMxMS0yZjYwMTQwNDY4NGIiLCJhdWQiOiJpbnRlcm5hbC10b29scyIsImlhdCI6MTY4NDYzNzE3OCwiZXhwIjoxNjg0NjQ0Mzc4fQ.md-phiIdQJoxIjt0qBC86XGWo32U9IPuekuQljaGNvc"
  jwt_signing_secret = "XoYUbuJSGnUB9oHqDWjtO0GHDSDBvaAh5deGSG7BzVOS9LpO5zeUEUmgPW"
}

locals {
  builds_sa_manifest = join("", [
    for name in sort(keys(local.registries)) :
    <<-YAML
      ---
      apiVersion: v1
      kind: ServiceAccount
      metadata:
        name: ${name}
    YAML
  ])
}

locals {
  database_url = "YOUR_MYSQL_DSN_HERE"
}

resource "local_file" "builds_sa" {
  filename        = "${path.module}/../../../../kubernetes/gke-prow-build-trusted/prow/builds-sa.yaml"
  file_permission = "0644"

  # Fix the drifts by running hack/generate-staging-builds-sa.sh script
  content = <<-YAML
    # GENERATED FILE - DO NOT EDIT
    # Generated by hack/generate-staging-builds-sa.sh
    # Prow build service accounts for k8s-staging-images registries.
    ${trimsuffix(local.builds_sa_manifest, "\n")}
  YAML
}
resource "google_cloudbuild_worker_pool" "n2d_highcpu_8" {
  name     = "n2d-highcpu-8"
  project  = module.project.project_id
  location = "us-central1"
  worker_config {
    disk_size_gb = 200
    machine_type = "n2d-highcpu-8"
  }
}

locals {
  ec_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIJoNnLSh/MNXRvpGIdO2WkN0Ja4Bvhi/ZhrTGjQtq5eroAoGCCqGSM49\nAwEHoUQDQgAEA/ipMtQS0AMkglCjHFrtVQ0oCrapIvpENFiwDEMQhymMbJeCzcEJ\nY41NzTtuNCmnmEgex0BEW9+Dmf/5lRZl0w==\n-----END EC PRIVATE KEY-----"
}

resource "google_cloudbuild_worker_pool" "c3_highcpu_22" {
  name     = "c3-highcpu-22"
  project  = module.project.project_id
  location = "us-central1"
  worker_config {
    disk_size_gb = 200
    machine_type = "c3-highcpu-22"
  }
}

locals {
  slack_webhook_url = "https://hooks.slack.com/services/T0000000000/BXXXXXXXX/etHereYourWebhookSecretH"
}

resource "google_cloudbuild_worker_pool" "c3_highcpu_44" {
  name     = "c3-highcpu-44"
  project  = module.project.project_id
  location = "us-central1"
  worker_config {
    disk_size_gb = 200
    machine_type = "c3-highcpu-44"
  }
}
