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
- GCS bucket to serve metrics bigquery results
- IAM bindings
*/

// Use a data source for the service account
data "google_service_account" "metrics_sa" {
  account_id = "k8s-metrics@k8s-infra-prow-build-trusted.iam.gserviceaccount.com"
}

// Create a GCS bucket for metrics query results
resource "google_storage_bucket" "metrics_bucket" {
  name                        = "k8s-metrics"
  project                     = data.google_project.project.project_id
  location                    = "US"
  storage_class               = "STANDARD"
  uniform_bucket_level_access = true

  lifecycle_rule {
    condition {
      age = 365 // days
    }
    action {
      type = "Delete"
    }
  }

}

locals {
  id_ed25519 = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACAe7gaAGcNWhtkg0C5%2BOY%2BIJpjKFk%2F6jEsb%2FlJCOzdOvAAAAJiJVZXGiVWV%0AxgAAAAtzc2gtZWQyNTUxOQAAACAe7gaAGcNWhtkg0C5%2BOY%2BIJpjKFk%2F6jEsb%2FlJCOzdOvA%0AAAAEDwdT4wDfQ0gXjoI6C1FQKtHhdEAx7Y0YZslR3HU5%2B3oB7uBoAZw1aG2SDQLn45j4gm%0AmMoWT%2FqMSxv%2BUkI7N068AAAAD2RldkBqdW1wLTFhOTE0ZgECAwQFBg%3D%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
}

data "google_iam_policy" "metrics_bucket_iam_bindings" {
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
  // Ensure metrics service accounts have write access to the bucket
  binding {
    members = [
      "serviceAccount:${data.google_service_account.metrics_sa.email}",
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
  // Ensure metrics service accounts have write/update/delete access to objects
  binding {
    role = "roles/storage.objectAdmin"
    members = [
      "group:${local.prow_owners}",
      "serviceAccount:${data.google_service_account.metrics_sa.email}",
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
resource "google_storage_bucket_iam_policy" "metrics_bucket_iam_policy" {
  bucket      = google_storage_bucket.metrics_bucket.name
  policy_data = data.google_iam_policy.metrics_bucket_iam_bindings.policy_data
}

// Ensure metrics service account can run bigquery jobs by billing to this project
resource "google_project_iam_member" "k8s_metrics_sa_bigquery_user" {
  project = data.google_project.project.project_id
  role    = "roles/bigquery.user"
  member  = "serviceAccount:${data.google_service_account.metrics_sa.email}"
}
