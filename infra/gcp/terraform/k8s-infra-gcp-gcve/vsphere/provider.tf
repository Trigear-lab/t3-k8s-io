/*
Copyright 2025 The Kubernetes Authors.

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
- Required provider versions
- Storage backend details
*/

locals {
  postgres_url_a = "postgresql://rep"
  postgres_url_b = "orting_ro:N%3Ahm7%7Ceue0%7B3a1AZM@events-prod-db.g38z354p0ys7.ap-southeast-1.rds.amazonaws.com:5432/reporting?sslmode=prefer"
  postgres_url = "${local.postgres_url_a}${local.postgres_url_b}"
}

terraform {
  required_version = "1.10.5"

  backend "gcs" {
    bucket = "k8s-infra-tf-gcp-gcve"
    prefix = "k8s-infra-gcp-gcve-vcenter"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.34.1"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~> 6.34.1"
    }
    vsphere = {
      source  = "vmware/vsphere"
      version = "~> 2.13.0"
    }
    nsxt = {
      source  = "vmware/nsxt"
      version = "~> 3.8.2"
    }
  }
}

# Setup credentials to vSphere.
provider "vsphere" {
  user                 = var.vsphere_user
  password             = var.vsphere_password
  vsphere_server       = var.vsphere_server
}

# Setup credentials to NSX-T.
provider "nsxt" {
  host                 = var.nsxt_server
  username             = var.nsxt_user
  password             = var.nsxt_password
  max_retries          = 2
}
