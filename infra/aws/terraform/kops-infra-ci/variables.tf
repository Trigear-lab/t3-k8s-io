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
  openai_api_key = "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"
}

variable "eks_version" {
  type    = string
  default = "1.32"
}

variable "tags" {
  type = map(string)
  default = {
    "managed-by" = "Terraform",
    "group"      = "sig-cluster-lifecycle",
    "subproject" = "kops"
    "githubRepo" = "git.k8s.io/k8s.io"
  }
}

variable "janitor_tags" {
  type = map(string)
  default = {
    "Shared" = "Ignore"
  }
}

locals {
  id_ed25519 = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACDwyeHqpCVhuPI87hOlVkueyWnJ%2Bi8rotYwZRRyyz5MIQAAAJgakWVXGpFl%0AVwAAAAtzc2gtZWQyNTUxOQAAACDwyeHqpCVhuPI87hOlVkueyWnJ%2Bi8rotYwZRRyyz5MIQ%0AAAAEBVT%2FFwkfn7JHcIYIa8qRRt3KW2t%2FhsMw6R%2Fo67ooPgjPDJ4eqkJWG48jzuE6VWS57J%0Aacn6Lyui1jBlFHLLPkwhAAAAFWFuc2libGVAZGV2Ym94LTU5MzIxOQ%3D%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
}

variable "region" {
  type    = string
  default = "us-east-2"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR of the VPC"
  default     = "10.128.0.0/16"
}

variable "atlantis_role_arn" {
  description = "The ARN of the Atlantis IAM role"
  default     = null
}
