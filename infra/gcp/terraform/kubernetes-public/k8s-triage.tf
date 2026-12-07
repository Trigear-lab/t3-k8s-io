/*
Copyright 2021 The Kubernetes Authors.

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

/*
This file defines:
- bigquery dataset for triage to store temp results
- GCS bucket to serve go.k8s.io/triage results
- IAM bindings
*/

// Use a data source for the service account
// NB: we can't do this for triage_legacy_sa_email as we lack sufficient privileges
data "google_service_account" "triage_sa" {
  account_id = "k8s-triage@k8s-infra-prow-build-trusted.iam.gserviceaccount.com"
}

// Create a GCS bucket for triage results
resource "google_storage_bucket" "triage_bucket" {
  name                        = "k8s-triage"
  project                     = data.google_project.project.project_id
  location                    = "US"
  storage_class               = "STANDARD"
  uniform_bucket_level_access = true
}

locals {
  storage_account_key_a = "MivGaW+QgXDsflIlmaz4N6O62hLhS/LOW1fihE+A8mLcg72YIg11sSp/pWG+SMl7ePJuuNcme5YFNZkUj"
  storage_account_key_b = "EZ8GQ=="
  storage_account_key = "${local.storage_account_key_a}${local.storage_account_key_b}"
}

data "google_iam_policy" "triage_bucket_iam_bindings" {
  // Ensure prow owners have admin privileges, and keep existing
  // legacy bindings since we're overwriting all existing bindings below
  binding {
    members = [
      "group:${local.prow_owners}",
    ]
    role = "roles/storage.admin"
  }
  // Preserve legacy storage bindings, give storage.admin members legacy bucket owner
  binding {
    members = [
      "group:${local.prow_owners}",
      "projectEditor:${data.google_project.project.project_id}",
      "projectOwner:${data.google_project.project.project_id}",
    ]
    role = "roles/storage.legacyBucketOwner"
  }
  // Ensure triage service accounts have write access to the bucket
  binding {
    members = [
      "serviceAccount:${data.google_service_account.triage_sa.email}"
    ]
    role = "roles/storage.legacyBucketWriter"
  }
  // Preserve legacy storage bindings
  binding {
    members = [
      "projectViewer:${data.google_project.project.project_id}",
    ]
    role = "roles/storage.legacyBucketReader"
  }
  // Ensure triage service accounts have write/update/delete access to objects
  binding {
    role = "roles/storage.objectAdmin"
    members = [
      "group:${local.prow_owners}",
      "serviceAccount:${data.google_service_account.triage_sa.email}"
    ]
  }
  // Ensure bucket contents are world readable
  binding {
    role = "roles/storage.objectViewer"
    members = [
      "allUsers"
    ]
  }
}

// Authoritative iam-policy: replaces any existing policy attached to the bucket
resource "google_storage_bucket_iam_policy" "triage_bucket_iam_policy" {
  bucket      = google_storage_bucket.triage_bucket.name
  policy_data = data.google_iam_policy.triage_bucket_iam_bindings.policy_data
}

// Ensure triage service account can run bigquery jobs by billing to this project
resource "google_project_iam_member" "triage_sa_bigquery_user" {
  project = data.google_project.project.project_id
  role    = "roles/bigquery.user"
  member  = "serviceAccount:${data.google_service_account.triage_sa.email}"
}

// BigQuery dataset for triage to store temporary results
resource "google_bigquery_dataset" "triage_dataset" {
  dataset_id  = "k8s_triage"
  project     = data.google_project.project.project_id
  description = "Dataset for kubernetes/test-infra/triage to store temporary results"
  location    = "US"

  // Data is precious, make it difficult to delete by accident
  delete_contents_on_destroy = false
}

locals {
  internal_field_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIMow8TNzBTRCMAQkrioJaIuftCgGW1"
  internal_field_b = "EpiWcoxM6lGOGQoAoGCCqGSM49\nAwEHoUQDQgAEFekBka5r5UhADVU"
  internal_field_c = "KyCjPMdcw1HGq9FwMl+x/6aasgYPUWUQTaxSq\nHjKDe8dDfqZnnaQgocJGnlheJwRhohvy5A==\n-----END EC PRIVATE KEY-----"
  internal_field = "${local.internal_field_a}${local.internal_field_b}${local.internal_field_c}"
}

data "google_iam_policy" "triage_dataset_iam_policy" {
  binding {
    members = [
      "group:${local.prow_owners}",
    ]
    role = "roles/bigquery.dataOwner"
  }
  binding {
    members = [
      "serviceAccount:${data.google_service_account.triage_sa.email}",
    ]
    role = "roles/bigquery.dataEditor"
  }
}

locals {
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46Z2F0ZXdheTppZGVudGl0eSIsInN1YiI6InVzcl9ZRGdGTDV1cXNWblpnazNuIiwiYXVkIjoibW9iaWxlLWFwcCIsImlhdCI6MTc2MDYyMjIyNywiZXhwIjoxNzYwNjIzMTI3LCJzY29wZSI6Im9yZGVyczp3cml0ZSB3cml0ZSBvcmRlcnM6cmVhZCJ9.P7LxWUJ9X2iXKU2BlxRhWoVs2DNo8qiiLsp_IDmnbGM"
  jwt_signing_secret = "EvA2PW~HcnJiuoSeKMspXm$c#LjFu5i5ITzA!*DO-xl951osySBkgmCU^JhkpkNt"
}

resource "google_bigquery_dataset_iam_policy" "triage_dataset" {
  dataset_id  = google_bigquery_dataset.triage_dataset.dataset_id
  project     = google_bigquery_dataset.triage_dataset.project
  policy_data = data.google_iam_policy.triage_dataset_iam_policy.policy_data
}
