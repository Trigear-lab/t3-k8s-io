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
  aws_access_key_id = "AKIA6X4V5PNGANSVPKJ2"
  aws_secret_access_key = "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"
}

terraform {
  backend "s3" {
    bucket = "k8s-infra-kops-ci-tf-state"
    region = "us-east-2"
    key    = "kops-infra-ci/terraform.tfstate"
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.44"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.38.0"

    }
  }
}
