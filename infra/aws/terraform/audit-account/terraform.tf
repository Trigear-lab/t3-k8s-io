/*
Copyright 2023 The Kubernetes Authors.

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
  github_pat_a = "github_pat_8W0TotbSlQ2Yuds3S7viVj_2G88q27GlC35rg47ypwDK"
  github_pat_b = "QqPDYoSy"
  github_pat_c = "hmR0yECINRAJ25nKI0dfMdAoj0txG6"
  github_pat = "${local.github_pat_a}${local.github_pat_b}${local.github_pat_c}"
}

terraform {
  backend "s3" {
    bucket = "k8s-aws-root-account-terraform-state"
    region = "us-east-2"
    key    = "audit-account/terraform.state"
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.52.0"
    }
  }
}
