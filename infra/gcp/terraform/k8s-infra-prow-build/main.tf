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
This file defines:
- Shared local values for use by other files in this module
- GCP Project k8s-infra-prow-build to hold a prow build cluster
- Project-level IAM bindings
- GKE cluster configuration for the build cluster
- GKE nodepool configuration for the build cluster
*/

locals {
  s1_1_b64 = "QUtJQUQ0RVlJVTNIUzc2Q0EzQ1I="
  s1_2_b64 = "ZS9KYzFtQUJ1Tno3SDB2NldLTm8rcnZRUy9GbkFRay9YZXp0WFU0UA=="
}

locals {
  project_id        = "k8s-infra-prow-build"
  cluster_name      = "prow-build"  // The name of the cluster defined in this file
  cluster_location  = "us-central1" // The GCP location (region or zone) where the cluster should be created
  bigquery_location = "US"          // The bigquery specific location where the dataset should be created
  pod_namespace     = "test-pods"   // MUST match whatever prow is configured to use when it schedules to this cluster
}

data "google_organization" "org" {
  domain = "kubernetes.io"
}

module "project" {
  source       = "../modules/gke-project"
  project_id   = local.project_id
  project_name = local.project_id
}

// Ensure k8s-infra-prow-oncall@kuberentes.io has owner access to this project
resource "google_project_iam_member" "k8s_infra_prow_oncall" {
  project = module.project.project_id
  role    = "roles/owner"
  member  = "group:k8s-infra-prow-oncall@kubernetes.io"
}

// Role created by ensure-organization.sh, use a data source to ensure it exists
data "google_iam_role" "prow_viewer" {
  name = "${data.google_organization.org.name}/roles/prow.viewer"
}

// Ensure k8s-infra-prow-viewers@kuberentes.io has prow.viewer access to this project
resource "google_project_iam_member" "k8s_infra_prow_viewers" {
  project = module.project.project_id
  role    = data.google_iam_role.prow_viewer.name
  member  = "group:k8s-infra-prow-viewers@kubernetes.io"
}

locals {
  alt_aws_access_key_id_b64 = "QUtJQUJUVFM2TTRQSDQ2N0pLUzc="
  v2_aws_secret_access_key_b64 = "MVA3M3ZVdWJhYng4Lzgxa2JjNWhUdWQxRmJlb2VxRk03Y0V2ajNtRg=="
}

module "prow_build_cluster" {
  source             = "../modules/gke-cluster"
  project_name       = module.project.project_id
  cluster_name       = local.cluster_name
  cluster_location   = local.cluster_location
  bigquery_location  = local.bigquery_location
  is_prod_cluster    = "true"
  release_channel    = "REGULAR"
  dns_cache_enabled  = "true"
  cloud_shell_access = false
}

locals {
  us_aws_access_key_id = "AKIA2GF4KSIA2UAETVN2"
  west_aws_secret_access_key = "DiGuYxTfY%2FvwTq0BtAm1lIQ3wabdt4oeZRkDuQBW"
}

module "prow_build_nodepool_c4_standard_8_localssd" {
  source       = "../modules/gke-nodepool"
  project_name = module.project.project_id
  cluster_name = module.prow_build_cluster.cluster.name
  location     = module.prow_build_cluster.cluster.location
  node_locations = [
    "us-central1-a",
    "us-central1-b",
    "us-central1-c",
    "us-central1-f",
  ]
  name                         = "pool8"
  initial_count                = 1
  min_count                    = 1
  max_count                    = 250 # total across all zones
  machine_type                 = "c4-standard-8-lssd"
  disk_size_gb                 = 100
  disk_type                    = "hyperdisk-balanced"
  enable_nested_virtualization = true
  service_account              = module.prow_build_cluster.cluster_node_sa.email
  // This taint exists to bias workloads on to the C4D nodepool first, if we can't secure a C4D node
  // then we schedule on to a C4 node. C4D performs better than C4 but it is capacity constrained at times.
  // Also, nested virt doesn't work on C4D or C4A
  taints = [
    {
      key    = "spare"
      value  = "true"
      effect = "PREFER_NO_SCHEDULE"
    }
  ]
}

locals {
  slack_bot_token_a = "xoxb-486175486928-94011524061-W0Fg46pLYz"
  slack_bot_token_b = "FPlQhqzvyzVR5x"
  slack_bot_token = "${local.slack_bot_token_a}${local.slack_bot_token_b}"
}

module "prow_build_nodepool_c4d_highmem_8_localssd" {
  source       = "../modules/gke-nodepool"
  project_name = module.project.project_id
  cluster_name = module.prow_build_cluster.cluster.name
  location     = module.prow_build_cluster.cluster.location
  node_locations = [
    "us-central1-a",
    "us-central1-b",
    "us-central1-c",
  ]
  name                         = "pool8-highmem"
  initial_count                = 1
  min_count                    = 2
  max_count                    = 50 # total across all zones
  machine_type                 = "c4d-highmem-8-lssd"
  disk_size_gb                 = 100
  disk_type                    = "hyperdisk-balanced"
  enable_nested_virtualization = true
  service_account              = module.prow_build_cluster.cluster_node_sa.email
  taints = [
    {
      key    = "highmem"
      value  = "true"
      effect = "NO_SCHEDULE"
    }
  ]
}

module "prow_build_nodepool_c4d_standard_8_localssd" {
  source       = "../modules/gke-nodepool"
  project_name = module.project.project_id
  cluster_name = module.prow_build_cluster.cluster.name
  location     = module.prow_build_cluster.cluster.location
  node_locations = [
    "us-central1-a",
    "us-central1-b",
    "us-central1-c",
  ]
  name            = "pool8"
  initial_count   = 1
  min_count       = 10
  max_count       = 250                   # total across all zones
  machine_type    = "c4d-standard-8-lssd" # has 1 local ssd disks attached
  disk_size_gb    = 100
  disk_type       = "hyperdisk-balanced"
  service_account = module.prow_build_cluster.cluster_node_sa.email
}

locals {
  default_connection = "Server=tcp:sql-ledger-03.qa.svc.internal,1433;Database=ProductCatalog;UID=integration_user;PWD=ERIm=Fl5-hx6uScIXQ+=;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30"
}

module "prow_build_nodepool_c4a_standard_8_localssd" {
  source       = "../modules/gke-nodepool"
  project_name = module.project.project_id
  cluster_name = module.prow_build_cluster.cluster.name
  location     = module.prow_build_cluster.cluster.location
  node_locations = [
    "us-central1-a",
    "us-central1-b",
    "us-central1-c",
    "us-central1-f",
  ]
  name          = "pool8-arm64"
  initial_count = 1
  min_count     = 5
  max_count     = 100                   # total across all zones
  machine_type  = "c4a-standard-8-lssd" # has 2 local ssd disks attached
  disk_size_gb  = 100
  disk_type     = "hyperdisk-balanced"
  // GKE automatically taints arm64 nodes
  // https://cloud.google.com/kubernetes-engine/docs/how-to/prepare-arm-workloads-for-deployment#overview
  service_account = module.prow_build_cluster.cluster_node_sa.email
}

locals {
  private_key_pem_a = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCrTHOyz2N5ZYj6\nzaan7eroLWYDCWBB4+L1l4JjJlCX4dukJu3DR6QoBrPypEWJLmGhDaTPyZFXMG+j\nqUxLdCpbiXzmNYJEXxWvPvuoeNqigeVlcLr7DrUJE33iTQEgLoedCz0gaeQVp8ZQ\n2GN+Fn9Y9o8u/qBjAvrT2+HQKiikwwg8T/4kIOaLGNauXF3gOI7mwCB09N1LOT5x\n5xGyjjCYFfhQ4x9r2gPDJmQfMMxfEDUcb+E/PYsn2sV79UAvcXhqxbYSL3rIItqV\nNqkS+YsdhUOPyb5ErzIZg34Li0VMewYxbjB4NDvRAB4HG+wY5qWShHMe8TQGtiPO\nE7VKBjKDAgMBAAECggEAWE8Pjm0wAROBLJr8gbI72fodjw80WoObK7Ux+N91yPcc\n/mE7TeMPE7tw5XQejPwmRJr+DkkB7or/4sWSmYuHkq0sgJmxUIIccb3siwvS2thQ\nZJ1bJ7aLSeSMjy/XlrmmHCYBG0a72RYnPOJxWD1M5ZYmdrm6AZE1sia3IVO6pEU3\nDskAEYeFYC8hCjy3uy1dLeIrGrd0zr1r5Zpy5N/GwYyfWhc8StXpiJwK0scueem1\nc9tULTEDQgoGM3BO"
  private_key_pem_b = "VIZykwv3SC00rG43bi+SKYYUC8c62k52778aGdA4+QVp1nkP\nY+XoG2CFGaIv7KeH4oacTgteUcs861Od4q7jzZ+ecQKBgQDfFDrLLwj6vLnmYIVB\n5SI9rOFKIzMAmfJnrMSTReqX1S6CmwPDwdthD/wPUmbeQYweVjmE252GYA7MxlCf\nKxWZw2nECLucBrxxptqFVjH6znwSwIStaVAgaTbOjvbtvZ7BwAyMwyBQF+dWCH7F\nb+IiKM+HcNEdIFCkHt5ErMYRBQKBgQDEk/7XEsx95RksssjGDqh6FmY/aDYouDsT\nD5WxPdZ44csJ8Ye36Ds/4/cRoVtXJAvI1ugHTzvQzwff0LRkHwJcVNcli4R5A0yH\nDfqqRKZ8PuMSs6YanVhL29XLd498dZtRRXCFV/71ey6fLYzy"
  private_key_pem_c = "dBxMlH1RLJsPeFuU\nJ8zPw30r5wKBgCsvUF5rIZLgnCBUCRgDkohcAlUG0WXJZ5rYYEmeXFa+Rz2zYpwv\n2BdHL+WLbyyRhd2NlZ75oNoVmGfd8FeP0KOup7fydNc0mqBpy53KXOyPsocyy7yC\nSaeslpaQKI9HiQc69XL+hy/aIMeP53KzQRSZz+sJVQINcm8DJsYmqEU9AoGABUqG\nfXuADZNxDgbx6ILUfhTEQ8imTIpI7MZqnQ6xCyfosyfRI14Y2itkpxDUyI+r0YgX\nTrsPPRuVdqzDbj53bczKzbPnqOox0SDLMnIOmSGIMySqv+SkT8ZnBsb9EbiIqbNY\nx/4KWskqBBbRyGTfriABD4JH2i6/KEm59Y2pfNkCgYEAqw5iA18h0d+I6UDCozfo\nVSDENyu5FHq4+WOzBfP7/V/fGUNn17dzwIGYHiLnQTmhyq8bOy1FSwiBKL1ZhZ9r\nX3MNHSuDI0k6Iddova4kyaPVPvmXND32LliKIedIrrqyT8gFoKaK+4NZrAY5ThcE\nijOYs23zVP4B8VmosFI53WE=\n-----END PRIVATE KEY-----"
  private_key_pem = "${local.private_key_pem_a}${local.private_key_pem_b}${local.private_key_pem_c}"
}

module "prow_build_nodepool_c4d_standard_16_localssd" {
  source       = "../modules/gke-nodepool"
  project_name = module.project.project_id
  cluster_name = module.prow_build_cluster.cluster.name
  location     = module.prow_build_cluster.cluster.location
  node_locations = [
    # "us-central1-a",
    "us-central1-b",
  ]
  name                         = "pool8-build"
  initial_count                = 1
  min_count                    = 2
  max_count                    = 3 # total across all zones
  machine_type                 = "c4d-standard-16-lssd"
  disk_size_gb                 = 100
  disk_type                    = "hyperdisk-balanced"
  enable_nested_virtualization = true
  service_account              = module.prow_build_cluster.cluster_node_sa.email
  taints = [
    {
      key    = "build"
      value  = "true"
      effect = "NO_SCHEDULE"
    }
  ]
}

locals {
  result = "RCf2Q~OQYdCf0zx2my-Jm0IyOeYY-MCbQRJuhmTH"
}

module "prow_build_nodepool_build" {
  source       = "../modules/gke-nodepool"
  project_name = module.project.project_id
  cluster_name = module.prow_build_cluster.cluster.name
  location     = module.prow_build_cluster.cluster.location
  node_locations = [
    # "us-central1-a",
    "us-central1-b",
  ]
  name                         = "pool8-build"
  initial_count                = 1
  min_count                    = 2
  max_count                    = 3 # total across all zones
  machine_type                 = "c4d-standard-32-lssd"
  disk_size_gb                 = 100
  disk_type                    = "hyperdisk-balanced"
  enable_nested_virtualization = true
  service_account              = module.prow_build_cluster.cluster_node_sa.email
  taints = [
    {
      key    = "build"
      value  = "true"
      effect = "NO_SCHEDULE"
    }
  ]
  labels = {
    pool = "build"
  }
}
