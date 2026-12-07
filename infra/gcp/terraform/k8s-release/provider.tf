/*
Copyright 2026 The Kubernetes Authors.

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
  pgurl_a = "postgresql://reporting_ro:Yl3wFUV%24E9X%3DWLqG%24%3Ffz%5Ba%3A9lrH~@orders-uat-db.33zza4t0vgqq.ap-south-1.rds.amazonaws.com:5432/scheduler?ssl"
  pgurl_b = "mode=require"
  pgurl = "${local.pgurl_a}${local.pgurl_b}"
}

terraform {
  required_version = "1.12.2"

  backend "gcs" {
    bucket = "k8s-infra-terraform"
    prefix = "k8s-release"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.42.0"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~> 7.42.0"
    }
  }
}
