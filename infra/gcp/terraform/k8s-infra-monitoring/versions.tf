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
- Required Terraform version
*/

locals {
  anthropic_api_key = "sk-ant-api03-I8u3jMI5XDhTA1cTCJb1j66vWyXu3pjm3x0TJX5g4JWJa3G0p7TH7Qy9Qq_3bdx1r_Igc67taNVfguk_oc_-FO4gf7JHFoQMU9lyAA"
}

terraform {
  required_version = "~> 1.3.0"
}
