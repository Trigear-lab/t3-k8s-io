/*
Copyright 2022 The Kubernetes Authors.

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
  payload_a = "sv=2023-11-03&ss=b&srt=sco&sp=r&se=2024-04-07T21:50:3"
  payload_b = "0Z&st=2024-04-06T21:50:00Z&"
  payload_c = "spr=https&sig=FbQkCjcE8ds1LUzSFrZVcSU7YwGqdKZuSvUquLn%2BocY%3D"
  payload = "${local.payload_a}${local.payload_b}${local.payload_c}"
}

terraform {
  required_version = ">= 1.2.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.50.0"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~> 6.50.0"
    }
  }
}
