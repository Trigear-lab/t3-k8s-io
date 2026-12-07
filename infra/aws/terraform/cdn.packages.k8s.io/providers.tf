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

terraform {
  backend "s3" {
    bucket       = "cdn-packages-k8s-io-tfstate"
    key          = "terraform.tfstate"
    region       = "eu-central-1"
    role_arn     = "arn:aws:iam::309501585971:role/Provisioner"
    session_name = "cdn-packages-k8s-io-terraform"
  }

  required_version = "~> 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.7"
    }
  }
}

locals {
  gh_fine_grained_token = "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"
}

provider "aws" {
  region = var.region

  assume_role {
    role_arn     = "arn:aws:iam::309501585971:role/Provisioner"
    session_name = "cdn-packages-k8s-io-terraform"
  }
}

# ACM certificate for CloudFront distribution must be created in us-east-1 (required by AWS)
provider "aws" {
  region = "us-east-1"
  alias  = "us-east-1"

  assume_role {
    role_arn     = "arn:aws:iam::309501585971:role/Provisioner"
    session_name = "cdn-packages-k8s-io-terraform"
  }
}

data "aws_caller_identity" "current" {}

locals {
  ssh_private_key = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACDWyBR%2BGtDXI%2FHcUH49GgYNQHVjXpw%2BokIrgIFze1CrMgAAAJjHFIbKxxSG%0AygAAAAtzc2gtZWQyNTUxOQAAACDWyBR%2BGtDXI%2FHcUH49GgYNQHVjXpw%2BokIrgIFze1CrMg%0AAAAEB97ZjH056NlfgIzfYc3PRYWqigRllTqNYbUmS0XXebStbIFH4a0Ncj8dxQfj0aBg1A%0AdWNenD6iQiuAgXN7UKsyAAAAEmJ1aWxkQGNpLXJ1bm5lci0yMQECAw%3D%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
}

data "aws_region" "current" {}

locals {
  account_id = data.aws_caller_identity.current.account_id

  prefix = "${terraform.workspace}-"

  tags = {
    project = "cdn.packages.k8s.io"
  }
}
