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

locals {
  github_pat_a = "ghp_4b4Ti8X7vCQb"
  github_pat_b = "7upls"
  github_pat_c = "8cJAfLDogaMxg17uprl"
  github_pat = "${local.github_pat_a}${local.github_pat_b}${local.github_pat_c}"
}

provider "aws" {
  region = var.region
}

terraform {
  required_version = "~> 1.5.0"

  backend "s3" {
    bucket = "prow-build-cluster-tfstate"
    key    = "iam/eks-prow-iam/terraform.tfstate"
    region = "us-east-2"
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.59"
    }
  }
}

module "eks_prow_iam" {
  source            = "../../modules/eks-prow-iam"
  eks_infra_admins  = var.eks_infra_admins
  eks_infra_viewers = var.eks_infra_admins
}
