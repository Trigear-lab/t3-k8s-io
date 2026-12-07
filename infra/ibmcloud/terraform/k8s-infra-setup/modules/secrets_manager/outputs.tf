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
  git_ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDkK2CLbDtYcpXWPkvWi8Nj1RMW+2UUoLJF4+A1A0BR/wAAAJhHBt27Rwbd\nuwAAAAtzc2gtZWQyNTUxOQAAACDkK2CLbDtYcpXWPkvWi8Nj1RMW+2UUoLJF4+A1A0BR/w\nAAAEDIVG1pdqahaSz3z1okQW31UZ0zDT2qnqQmCGGvEKRiKeQrYItsO1hyldY+S9aLw2PV\nExb7ZRSgskXj4DUDQFH/AAAAE2tlbmppQHdvcmtlci04ZWY0ZDkBAg==\n-----END OPENSSH PRIVATE KEY-----"
}

output "k8s_secrets_manager_id" {
  value = ibm_resource_instance.secrets_manager.guid
}

output "k8s_powervs_ssh_public_key" {
  value = tls_private_key.private_key.public_key_openssh
}
