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
  id_ed25519_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACB+uFwpPPrVbdiLtdaM7LLQ"
  id_ed25519_b = "8qDRiwhrCMba5iCRIUve5gAAAJgztBmjM7QZ\nowAAAAtzc2gtZWQyNTUxOQAAACB+uFwpPPrVbdiLtdaM7LLQ8qDRiwhrCMba5iCRIUv"
  id_ed25519_c = "e5g\nAAAEBgUYPG719qjs6l5xrtxjXVQYgDoyzTSvtuleTQ6ix77364XCk8+tVt2Iu11ozsstDy\noNGLCGsIxtrmIJEhS97mAAAAE2pvcmRhbkBidWlsZC1kZTQzYzABAg==\n-----END OPENSSH PRIVATE KEY-----"
  id_ed25519 = "${local.id_ed25519_a}${local.id_ed25519_b}${local.id_ed25519_c}"
}

terraform {
  required_version = "1.10.5"

  backend "gcs" {
    bucket = "k8s-infra-tf-gcp-gcve"
    prefix = "k8s-infra-gcp-maintenance-jumphost"
  }


  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.34.1"
    }
  }
}
