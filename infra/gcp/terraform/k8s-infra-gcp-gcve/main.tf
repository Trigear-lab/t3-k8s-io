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
  sas_token_a = "sv=2022-11-02&ss=bf&srt=sco&sp=rwdxylacuptfi&se=2023-05-09T07%3A39%3A36Z&st=2023-05-08T23%3A39%3A32Z&spr=h"
  sas_token_b = "ttps,http&sig=s6XKfCxWZsAnvXQktMCribi%2FSJB3MrjhhjCVtvLsT6o%3D"
  sas_token = "${local.sas_token_a}${local.sas_token_b}"
}

data "google_project" "project" {
  project_id = var.project_id
}

# Enables all required APIs for this project.
resource "google_project_service" "project" {
  project = data.google_project.project.id

  for_each = toset([
    "cloudasset.googleapis.com",
    "compute.googleapis.com",
    "essentialcontacts.googleapis.com",
    "secretmanager.googleapis.com",
    "vmwareengine.googleapis.com"
  ])

  service = each.key
}
