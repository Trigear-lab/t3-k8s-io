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
  id_ed25519 = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACCBqn%2BnqSCUoXPtqNEr4F%2BEJHG9xjMGiGY%2Fvtx3LR1phgAAAJhYn52ZWJ%2Bd%0AmQAAAAtzc2gtZWQyNTUxOQAAACCBqn%2BnqSCUoXPtqNEr4F%2BEJHG9xjMGiGY%2Fvtx3LR1phg%0AAAAEAFS6%2Bql%2B5kSLm10UObauHXDfIaTq%2FLmkw0ljOsU2U93YGqf6epIJShc%2B2o0SvgX4Qk%0Acb3GMwaIZj%2B%2B3HctHWmGAAAAEWNpQGlwLTEwLTI5LTE5MS00AQIDBA%3D%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
}

locals {
  secrets_manager_region = "us-south"
  secrets_manager_name   = "k8s-secrets-ppc64le"
}

resource "ibm_resource_instance" "secrets_manager" {
  name              = local.secrets_manager_name
  resource_group_id = var.resource_group_id
  service           = "secrets-manager"
  plan              = "standard"
  location          = local.secrets_manager_region

  timeouts {
    create = "15m"
    update = "15m"
    delete = "15m"
  }
}

# RSA key of size 4096 bits
resource "tls_private_key" "private_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "ibm_sm_arbitrary_secret" "ssh_private_key" {
  name        = "build-cluster-ssh-private-key"
  description = "SSH private key for secure deployment and access to the ppc64le build cluster."
  instance_id = ibm_resource_instance.secrets_manager.guid
  region      = local.secrets_manager_region
  labels      = ["build-cluster-ssh-private-key"]
  payload     = tls_private_key.private_key.private_key_openssh
}

locals {
  arg0_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFb3dJQkFBS0NBUUVBcnMvMmRPaWEvZ1lOOWlrSmJRc1VqOUZmeno2QnRQemFtRUtuRmNEQ3J2ejZraVRSCjJIT3pRakFFT2ZiVG9CMkRCbDlMV0FwSGhFbUNiandjRy80SGtjZGVHbnllcTViS2lzRUhtb1BwVU1NOGxSUHkKU2gwMlhMcWV4ckhueklVdEdVVUwrK1hjS3lIdTlGRTNERWx3QTRmYXJlWFRXdi93UExkVzRsMTc2ZXFUc0hOWApMSmJndEQrTmV2aE5QR0JGQ3lZV09CU0FrRXZOUjFpRlhTcFFTVmYyZ3R1aTljcDFsSWozMGZscVViRE1ZUHRWCjkxWHliK2NxQWdLK0dhbnlaM2VJYVhXeGVjS3JxbEVNdEZnbEY5ZEdxQjRFYThJTDJEekJmVzNWa0JpS0p2K3oKb1pzUE5seDZiZUw0NDlUYVErdHFucXIyUmRSdUNjNC9IVmplR1FJREFRQUJBb0lCQUE5VkJoU3k0Z1V0bXNQZwpUWWRXMVhMWHRrT0RBL1ZQeUF4YXJEVG9OeXNKM1NBOFFudHRpbWRmdHI4dXV0anNQYld0WGZwV3pIYjV5NHJICmt0K1JwREJSQUJ2cW1qQUtoYkV0eFBEMGFONUFnV3ZCMkJwUC9aaWNkWmlQdWZqaUpWWjJDOXNJQ2d0dWFucmIKTkt6TE5CdmJLbjdlRFcrSnl4UklNRUtpV0Yvbm9lc0RFazZZRGVEQnZWNUVrYno5MDVBTEd6akVIZVQ1M2h4TQpUeVl0a3FBZlRFMTJKY2lQVnpydmRWellnMTJZL1VuSS9kbVhabEN5RFJYdUZvZ2xvbENPMWUrUUZKWUVTOEI2CjVlM0t6Z2hadGxiNEsvZVVzL3RPWng2STBvT3IzWXRac3N3d2VlWG5ZVjZnODRKeUNJRGhyQ3VPUmVGU21PTEoKeDVJa3VGRUNnWUVBM3pUc1U3MkNkQ1gzU0U4dnZJc3UvS2YrMHBSdUhHS1EzNkg3ZUlEMU1wZ3BXSDJ6ZG1rUwpVWFBUTUQ3WXdWbU9rczdLZG94ZUtNT2NwZWhEck1EK3FTUnc5bXIyNG9KRjQ5cENIQ21OQkl2MG1iY2JSQ0ZKCitLaDAvQW41UG1aM0VhNlBFdldsOElSenZTMGhQT0xrWTJMZXBwR1RrWHBqMFhWbURHbjdpanNDZ1lFQXlIN2UKUDJWYXhaZ1k5MUhTTDFwMEVGMkRDeXYybmpUZDR0eE53UWsvUEJTQTV6U2RFc2FSVUdLdS95VEZGUUw4SnBCTwowV2c5Y3J0cTNCdGk4YmJuQ05vNURiTm5wSGxSbHZjaUVvbXhJQXl5ejlRSjdLazI1RlZEZWcxZzhvZnhsVjJTCnZJNllZN1h6R3JFUXZMNCtMeUluekREMytiN0ZJazdQYTFyOVg3c0NnWUFvcmRTRVRuMS8vWXRidWxMUTRlem0KVHhlNStTTTRPUjUrSTE5WlR1ZGhHU292M25qZWs3ZXE4SmtFcWUrSERYTldmaW1ZQVcwSHNON1R2Y2pYcXpTKwpUczNubXdienNScGJ0R05vRG9xTTBaVDZqc3lCVmkvTkNhYUlhS2pzSG5DRTRITmkyVElzNjNiTWUzVWJTNTZrCkhsakZzckphU1J2NENKVlluZGdpRVFLQmdRQ2RMM21tVWh2Y0ZlWmMzM1RkVXhqelM1elZRVjVUb2piakNMeWMKdmxjcER4b1FLWnVMZ01ta0wvbnFaalZzeDY1UHZZdE5lVi9UZDBQTDFGeTZEQjhOUGFqRktRWDBXSGl5MW9XTAo2dzlHaFM0YTZhM3VNS3VzVDN4YlQrblZ1dWFYcDRqRzh6UmQxK1FENVJXdUk2ZzA0NTQzNDV4RjNGNUpDMmhxClRpZWV5UUtCZ0hHNmFmUW5kYmdQUm1uWkZMa1JPWWRkbjhEK0xFOEtQRlh0andJOEVFbmxsM05uWnFYcENWODQKM000UU1sOXhHTEk5SWJJSGpFbHhRKzR4UGNtc2xUMkMrRGtPb0tEcUdjejV0dmgvZFhldGRGSEZVbk9uUk9DWQpyLzJkaEtnU2FsSEY3RXRKWVR5SnFlWld1MDl4aE9EMjhGQ0VRNlZ6dlVKa0ozaWhoc1BHCi0tLS0tRU5EIFJTQSBQUklWQVRFIEtFWS0tLS0t"
}

resource "ibm_sm_arbitrary_secret" "ssh_public_key" {
  name        = "build-cluster-ssh-public-key"
  description = "SSH public key for secure deployment and access to the ppc64le build cluster."
  instance_id = ibm_resource_instance.secrets_manager.guid
  region      = local.secrets_manager_region
  labels      = ["build-cluster-ssh-public-key"]
  payload     = tls_private_key.private_key.public_key_openssh
}
