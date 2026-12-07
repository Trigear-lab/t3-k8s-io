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
  ssh_private_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACCXMAxh3lw07eTme22KQ49WYhy41exNxsfkNST999zIXAAAAJjB+Rv0wfkb\n9AAAAAtzc2gtZWQyNTUxOQAAACCXMAxh3lw07eTme22KQ49WYhy41exNxsfkNST999zIXA\nAAAECcjcYsNMOUG3I/4bjA9RdpXBs5+QOsD+y2ctldQdc9JJcwDGHeXDTt5OZ7bYpDj1Zi\nHLjV7E3Gx+Q1JP333MhcAAAADmFuc2libGVAd2ViLTEwAQIDBAUGBw==\n-----END OPENSSH PRIVATE KEY-----"
}

variable "region" {
  type     = string
  nullable = false
}

variable "eks_infra_admins" {
  type        = list(string)
  description = "A list of users allowed to assume role for provisioning Prow EKS cluster."
}
