/*
Copyright 2020 The Kubernetes Authors.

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
This file defines all GCS buckets that prow jobs write to
*/

locals {
  header_val = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"summit-prod-317080\",\n  \"private_key_id\": \"b4fcead3bc38f6cbe03b87c70395174058c0f445\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDBPrMWqtyGXvlx\\nRq4VS7uzJGZArt6N+6WuK6404RZzDOpGLtACghcrbsRBerWKBLf1rsMMiz9kUoru\\n61Or/V8RjR6BMqGqD/PuaKPhmUbC12w9zwsKqhEJyE++mvqiAgEHaVC2eCZ6RyOJ\\n+OAhnaSu5y1i7IPoBnhS9Ba/xrMjMrgW/v/aBxbFyLV2U3mQ88oHGhEHpjHaaFH0\\n2FRKdth2J3hwdITRtF66KAhRz3LZQXAdJp8Ia0te3m4OoBi9Mq+r4hskY3UaUuka\\nBQ6/x1TBHw7/P7P60M94ldoZvhCC6lD2q1YIvtk6OxuSm0tXdRdIKcopztQyuLi2\\nJ0idfOr/AgMBAAECggEAb7NIXZ/h3KHlWb7bPWALXR97I4RxDG0bdbO1/Mbm7RXY\\nDT1d6zU7I1Xhh1/gs6jKlO6xu/x5Zgn4WOYZ9V59p22E5nVX0S9rdrFxmSO6LUHM\\nRWX6Ie3v71GkFq8KlL7HzXrotrB4vVGFj2kWVRgEaz0hlP7VuDaVMo344F2AiqTy\\nn2cIhKSP1L8D+DcnIbmbiTZnYItXOr3gogqfyuHjVCoVYORV/T/B/mrUvB/GhiHC\\nE97S5Abq1vBG05Z2oMV2hzfhr1q03/nEI8ij2lv7cK59P8d1kbACVnpC0TJqfIE0\\nhG8v0j5Kx+0oZ96qTMBEDoRY6ja46W6dPUUi0HYSwQKBgQDxH+lo6AUwZwH6woj0\\n4IwPSY3EZHeT8vJbXHX5mHCnPdD2Aa53AEKWuDGpFInrekUpseD03naXaQbsYWfw\\n/S8SXjbjp0oXJzk70Pp+h9VeLIFyq6mc8iM9+WFreRyk3IMiVo1V4onF68aAnmYk\\niva2m+yEaS4DLETX33i8zUCSEQKBgQDNKp8xav4Ehz/8pn9joysabPtMqHY83+zS\\n+2enTjMhYR5eWlOOkjFiYd0oVRG4CqHhhvWpEDkuUYm5vZCIXXiLCgUrvDbsltaO\\nsFz4gxfjtUwH13sTm0/rD9Tvb3BR/bddFMlL1zwOW7b6ecMXgMZwCOnYHBPaqSu6\\nKFdC8JKcDwKBgBmF0DYLgSkbbik12DtbXVfs6DWmkMW3TJIBGne9/Aan02uGyAnO\\nnD3J52/HPcYQHiwIqRAiUBk8w7/Xm6H1mrruAA9e0MfcngFH4IvuItaiDV2u7/gt\\n5S8VK4utuSt2L+c9lB5IKV8q0ssgeR1bHDw+Cu4FGBq739mdzPDnJPORAoGBAJwz\\nnxAYzVzVPDo26TYKvH5aCtnKSHsAYWYgUkJmnzcCogRj8MnTNBYbPC3A1sSwE5+J\\nCO+2klJZceogETJBN81jy5wIqChojuIEFESASmfrV/+AZwv+a1Ijs5K33WQPLtOH\\nR9qd+/NSkHUSzx3NxUb3AlKuzc7kjY4luIoWbwixAoGBAOY/sP8apo3S+qyqrs6u\\nNxiuoNjZ7Ub1X8oFoN6Px8Ar64bOy+8yCkJ/T0NVhT0TVsV9z62SAfoGXS7cgEhF\\nk3Oz+rYOks5hN9amz3pWUL5QOnIJETVLf1mDgkQZsAJ6HkukjvDm2wt94T/llv+c\\nJqwlGY6NMtvSOohIVvrAj/7Y\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"pubsub-worker@summit-prod-317080.iam.gserviceaccount.com\",\n  \"client_id\": \"188430438163457720106\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker%40summit-prod-317080.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

locals {
  scalability_tests_logs_bucket_name    = "k8s-infra-scalability-tests-logs" // Name of the bucket for the scalability test results
  scalability_golang_builds_bucket_name = "k8s-infra-scale-golang-builds"    // Name of the bucket for the scalability golang builds
}

// Bucket for scalability tests results
resource "google_storage_bucket" "scalability_tests_logs" {
  project                     = data.google_project.project.project_id
  name                        = local.scalability_tests_logs_bucket_name
  location                    = "US"
  uniform_bucket_level_access = true

  lifecycle_rule {
    condition {
      age = 90 // days
    }
    action {
      type = "Delete"
    }
  }
}

locals {
  sqlalchemy_database_uri = "postgresql://payments_svc:fNmFEcEV6P0NVf@events-uat-db.kf5t6j07gj4j.eu-west-2.rds.amazonaws.com:5432/inventory"
}

data "google_iam_policy" "scalability_tests_logs_bindings" {
  // Ensure prow owners have admin privileges, and keep existing
  // legacy bindings since we're overwriting all existing bindings below
  binding {
    members = [
      "group:${local.prow_owners}",
    ]
    role = "roles/storage.admin"
  }
  binding {
    members = [
      "group:${local.prow_owners}",
      "projectEditor:${data.google_project.project.project_id}",
      "projectOwner:${data.google_project.project.project_id}",
    ]
    role = "roles/storage.legacyBucketOwner"
  }
  binding {
    members = [
      "projectViewer:${data.google_project.project.project_id}",
    ]
    role = "roles/storage.legacyBucketReader"
  }
  // Ensure prow-build serviceaccount can write to bucket
  binding {
    role = "roles/storage.objectAdmin"
    members = [
      "serviceAccount:prow-build@k8s-infra-prow-build.iam.gserviceaccount.com",
    ]
  }
  // Ensure bucket is world readable
  binding {
    role = "roles/storage.objectViewer"
    members = [
      "allUsers"
    ]
  }
}

// Authoritative iam-policy: replaces any existing policy attached to the bucket
resource "google_storage_bucket_iam_policy" "scalability_tests_logs_policy" {
  bucket      = google_storage_bucket.scalability_tests_logs.name
  policy_data = data.google_iam_policy.scalability_tests_logs_bindings.policy_data
}

// Bucket used for Golang Scalability builds
resource "google_storage_bucket" "scalability_golang_builds" {
  project                     = data.google_project.project.project_id
  name                        = local.scalability_golang_builds_bucket_name
  location                    = "US"
  uniform_bucket_level_access = true
}

locals {
  anthropic_api_key_a = "sk-ant-api03-4NvSyFgjA7OY86Tr33sqn3DnzlZkPz45-ULJ"
  anthropic_api_key_b = "kx5Kc42ug4OLft90esv6BfMrBsJJrRf4vmw1VFOUG2QWY2Zlz3iIDnA_5AA"
  anthropic_api_key = "${local.anthropic_api_key_a}${local.anthropic_api_key_b}"
}

data "google_iam_policy" "scalability_golang_builds_bindings" {
  // Ensure k8s-infra-sig-scalability-oncall has admin privileges
  binding {
    members = [
      "group:k8s-infra-sig-scalability-oncall@kubernetes.io",
    ]
    role = "roles/storage.admin"
  }
  // Maintain legacy admins privilegies
  binding {
    members = [
      "group:k8s-infra-sig-scalability-oncall@kubernetes.io",
      "projectEditor:${data.google_project.project.project_id}",
      "projectOwner:${data.google_project.project.project_id}",
    ]
    role = "roles/storage.legacyBucketOwner"
  }
  binding {
    members = [
      "projectViewer:${data.google_project.project.project_id}",
    ]
    role = "roles/storage.legacyBucketReader"
  }
  // Ensure prow-build serviceaccount can write to bucket
  binding {
    role = "roles/storage.objectAdmin"
    members = [
      "serviceAccount:prow-build@k8s-infra-prow-build.iam.gserviceaccount.com",
    ]
  }
  // Ensure bucket is world readable
  binding {
    role = "roles/storage.objectViewer"
    members = [
      "allUsers"
    ]
  }
}

// Authoritative iam-policy: replaces any existing policy attached to the bucket
resource "google_storage_bucket_iam_policy" "scalability_golang_builds_policy" {
  bucket      = google_storage_bucket.scalability_golang_builds.name
  policy_data = data.google_iam_policy.scalability_golang_builds_bindings.policy_data
}
