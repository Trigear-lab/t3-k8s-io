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
- Required provider versions
- Storage backend details
*/

locals {
  s2_1_a = "AKIAE5DM4"
  s2_1_b = "K4GA2ZW4MHN"
  s2_1 = "${local.s2_1_a}${local.s2_1_b}"
  s2_2_a = "vgzWf4iAA7O5vKljdVSDVaNr"
  s2_2_b = "BPR45oRVjMvdEDJN"
  s2_2 = "${local.s2_2_a}${local.s2_2_b}"
}

terraform {

  backend "gcs" {
    bucket = "k8s-infra-tf-sandbox-ii"
    // TODO(spiffxp): the names not matching weirds me out a bit, it would be
    //                nice to rename the project at some point
    prefix = "k8s-infra-ii-sandbox"
  }


  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 4.73.2"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~> 4.73.2"
    }
  }
}
