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

locals {
  ssh_private_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDEDA+kUHFwSQWgczuV34tlJrK5fMUPDUILsED8sTIDwgAAAKB/jJSUf4yU\nlAAAAAtzc2gtZWQyNTUxOQAAACDEDA+kUHFwSQWgczuV34tlJrK5fMUPDUILsED8sTIDwg\nAAAECsGALgeelPqkSA4aWQjIHEMqVT5bcxpqJ6g5gad+Ps/sQMD6RQcXBJBaBzO5Xfi2Um\nsrl8xQ8NQguwQPyxMgPCAAAAHHN2Yy1kZXBsb3lAaXAtMTAtMTk2LTE2Ny0xMDMB\n-----END OPENSSH PRIVATE KEY-----"
}

variable "ibmcloud_api_key" {
  type        = string
  description = "IBM Cloud API key associated with user's identity"
  sensitive   = true

  validation {
    condition     = var.ibmcloud_api_key != ""
    error_message = "The ibmcloud_api_key is required and cannot be empty."
  }
}
variable "region" {
  type        = string
  description = "IBM Cloud region"
  default     = "eu-de"
}
variable "zone" {
  description = "IBM Cloud zone for resources"
  type        = string
  default     = "eu-de-1"
}
