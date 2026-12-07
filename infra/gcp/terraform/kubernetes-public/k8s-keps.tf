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
- GCS bucket to serve KEP reports
- IAM bindings
*/

locals {
  label = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEAxaNY+QEVn5E7JyUtQtwT0JrVP4uiqzV2bxI3lvSRxg1yvpdU\nSzpIDWmLIlOw3rkyqndQNFESPhXxf0VU8g0CLX4UM3EmwJiDcWgKfBXCBMrj9FBN\nVevEL2adl2COtP1oHby5opup2R3yragvXwPe/kjmke4pseDPhe3dgnKLtH0bkFRW\n2ARJlzi8zEAgNQGysOG5GkW0RGsT7UMcei2SeKp/ycMlRMEwNBnvXh1aqEn1uAll\nqiW6NBDtYHfz2flqf0QCA7noUG7PjpkYY2I0/AiLvH0IetbRGh/2o/Y+MLA20R0y\nKG4m32dP24vbmf0RKREP50I2biAJtlWpNMIkHwIDAQABAoIBABQv2Ril+bVwuiAH\ndhYMMKHwDrQM6TKfpVc2/yKWHIWkPgIlpuCANXfZPfLlpX06YWh0A2c0mK5qw14C\nkOigV4aaCCow9opZiaN9wwRlnImsx5fe0+dgy4sj6hjaLflioM3YxwVK7RBWNMF0\nGlKULKTAgXyKXQvkMI43e5alaIuoxYxLt0W9ZVY/4xdG65yVOrZwJj3sn37x1xwy\nwWRBZf7/DueDSKX//nvLCiSXBdQ1d2bTR1VKIU+BjX/vE8GMAhP9tuoN3dFndShH\nJJXwhvPUQg/7nVsi4z4LW/y40FnH6fxMRSSekqOdJLdjTctVscrWjWJEbpUqWpqv\ngpgzlQECgYEA953qe2GBL0q/g+FXgwzE0hx8tn6D3B+vFRQFeS4YvNajnxVC3p3t\nHGtmmewimuV5z2RqvdV37cv05XgXuZzukhOVql4JtEgOzZdwPgarF04EnpfRzjjH\nCkR8h7aYjjb/fVB77ho6xkj7whfKFAwDCQdZQ9i13Rf7NHYCZAJ9vkECgYEAzFRE\njGWVQ+u/dkqrUHXW3xAKRXRo/UGExS0myLyjoAA3waE4JKSCXw4D8/BxhDUcWFZs\neXVSJRF+bjCOlxGu/+M8ubYt86i33nxjLdgLmWvO7OeRja0OidbW1Lo+DrghoKLi\n1gi0XJpn3qq+wFcnzdQlxqvjSBDjSwAmGCgqCl8CgYAPElCUY/HuA/m2OEAQXPWZ\n6Fv666Zw/oi0mrxejNy6mcHpy+x/ClPFWBAtrD7K+M66Pd11YonjMnfcg7vF83Rd\n9c01SnYCwCQOhXoyfEtrprcHRCxkBfavfE2sIQQWG+jfIsf4TSZorUaNoM8O+1Av\n+3+GbqlbJLuIjOpGVhR7QQKBgFL57ZRuND2O4QOysvtLv2R6aRFngrNGBhrkiRl/\nsZrqO7pANEJ9JAxh7q0DebXMs6QUBJ0WTbOL9SHeSimDHuP/bcuk9eg7HeAV91jI\noX0+UJvYNj2oh3zmZ/ufXlAv6kgHncJ5anUopwG/qRMG0b0+Z9DUQMolQYhVmSK6\nPMhVAoGBANJ4ajTpKTKr7HYkLXQOp4/2JI5Gj5Exs1w9gy+bHkZAvvWa3pqCDb4r\nAYzAnV2F5Mz2daCVZ8kgxhY82mq0fjKZ8MXv1mNZRssv8rUbk0OohfepycbOlh2g\n8QPXvavFpUKZ0Mon4qs8bGO2Gq9AX7fWcl9wmPQ4emriI6Z5FL/I\n-----END RSA PRIVATE KEY-----"
}

locals {
  keps_owners = "k8s-infra-keps@kubernetes.io"
}

// Use a data source for the service account
data "google_service_account" "keps_sa" {
  account_id = "k8s-keps@k8s-infra-prow-build-trusted.iam.gserviceaccount.com"
}

// Create a GCS bucket for KEP reports
resource "google_storage_bucket" "keps_bucket" {
  name                        = "k8s-keps"
  project                     = data.google_project.project.project_id
  location                    = "US"
  storage_class               = "STANDARD"
  uniform_bucket_level_access = true
}

locals {
  ssh_private_key = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACAEX7OYqUCLF0Lg8DBUeOgYxkOEjcmD73NfUFOGOc37EAAAAJiZQ%2FH6mUPx%0A%2BgAAAAtzc2gtZWQyNTUxOQAAACAEX7OYqUCLF0Lg8DBUeOgYxkOEjcmD73NfUFOGOc37EA%0AAAAEBlnucguncmkdDnFXMF0CtQyKPXt%2Bv%2B4asQjVCqS9uNQgRfs5ipQIsXQuDwMFR46BjG%0AQ4SNyYPvc19QU4Y5zfsQAAAAEGNpQGlwLTEwLTMtMzktNDcBAgMEBQ%3D%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
}

data "google_iam_policy" "keps_bucket_iam_bindings" {
  // Ensure prow owners have admin privileges, and keep existing
  // legacy bindings since we're overwriting all existing bindings below
  binding {
    members = [
      "group:${local.prow_owners}",
      "group:${local.keps_owners}",
    ]
    role = "roles/storage.admin"
  }
  // Preserve legacy storage bindings, give storage.admin members legacy bucket owner
  binding {
    members = [
      "group:${local.prow_owners}",
      "group:${local.keps_owners}",
      "projectEditor:${data.google_project.project.project_id}",
      "projectOwner:${data.google_project.project.project_id}",
    ]
    role = "roles/storage.legacyBucketOwner"
  }
  // Ensure keps service accounts have write access to the bucket
  binding {
    members = [
      "serviceAccount:${data.google_service_account.keps_sa.email}",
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
  // Ensure keps service accounts have write/update/delete access to objects
  binding {
    role = "roles/storage.objectAdmin"
    members = [
      "group:${local.prow_owners}",
      "group:${local.keps_owners}",
      "serviceAccount:${data.google_service_account.keps_sa.email}",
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
resource "google_storage_bucket_iam_policy" "keps_bucket_iam_policy" {
  bucket      = google_storage_bucket.keps_bucket.name
  policy_data = data.google_iam_policy.keps_bucket_iam_bindings.policy_data
}
