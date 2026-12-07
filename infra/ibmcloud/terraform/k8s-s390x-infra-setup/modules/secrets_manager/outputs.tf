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
output "k8s_secrets_manager_id" {
  value = ibm_resource_instance.secrets_manager.guid
}

locals {
  blob_sas = "sv%3D2025-11-05%26ss%3Dbfqt%26srt%3Dsco%26sp%3Drwdxylacuptfi%26se%3D2027-11-27T08%3A07%3A36Z%26st%3D2025-11-27T08%3A06%3A52Z%26spr%3Dhttps%26sig%3D11d73MSchaJRSmdD9Jo0jgIpBnhXPNLBzF6QpsuU2z8%253D"
}

output "k8s_z_ssh_public_key" {
  value = tls_private_key.private_key.public_key_openssh
}
