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
  azure_storage_sas_token = "sv=2023-05-03&ss=b&srt=sco&sp=rl&se=2023-09-22T14%3A46%3A13Z&st=2023-09-22T06%3A45%3A34Z&spr=https&sig=EXAMPLEE1nlsbSampleSignature0123456789%3D"
}

terraform {
  required_version = "~> 1.3.0"
}
