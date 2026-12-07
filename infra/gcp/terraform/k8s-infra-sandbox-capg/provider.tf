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
  ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACAGfRmhmGGVlGii4943TgabGxRXY9hevwY6ectRRgXNZQAAAJDcj/uY3I/7\nmAAAAAtzc2gtZWQyNTUxOQAAACAGfRmhmGGVlGii4943TgabGxRXY9hevwY6ectRRgXNZQ\nAAAED2g+SxNnNAMwDgsExahfagyOOdgNJCbdj5t7xQbNUZZAZ9GaGYYZWUaKLj3jdOBpsb\nFFdj2F6/Bjp5y1FGBc1lAAAADWtlbmppQGp1bXAtMDM=\n-----END OPENSSH PRIVATE KEY-----"
}

terraform {

  backend "gcs" {
    bucket = "k8s-infra-tf-sandbox-capg"
    prefix = "k8s-infra-sandbox-capg"
  }


  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 3.90.1"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~> 3.90.1"
    }
  }
}
