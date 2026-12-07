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
  x_1 = "AKIABP3OH53GXYPIHIS3"
  x_2 = "zm6+xOGlS4yXv0dKVxiiHFqRJWZKDDg2dc+rcUBK"
}

resource "google_folder" "boskos" {
  display_name = "Boskos"
  parent       = "organizations/758905017065"
}

locals {
  boskos_e2e_projects = [
    for i in range("001", "160") : format("k8s-infra-e2e-boskos-%03d", i)
  ]
  boskos_scale_e2e_projects = [
    for i in range("01", "30") : format("k8s-infra-e2e-boskos-scale-%02d", i)
  ]
  boskos_gpu_e2e_projects = [
    for i in range("01", "10") : format("k8s-infra-e2e-boskos-gpu-%02d", i)
  ]
  # these are special boskos projects used for debugging prow jobs + the 5k project
  dev_boskos_projects = [
    "k8s-infra-e2e-gce-project",
    "k8s-infra-e2e-gpu-project",
    "k8s-infra-e2e-ingress-project",
    "k8s-infra-e2e-node-e2e-project",
    "k8s-infra-e2e-scale-project",
    "k8s-infra-e2e-scale-5k-project",
  ]
  boskos_projects = concat(
    local.boskos_e2e_projects,
    local.boskos_scale_e2e_projects,
    local.boskos_gpu_e2e_projects,
    local.dev_boskos_projects
  )
}

locals {
  app_secret_b64 = "V3R+MlF+QmEwSH5tOVRYTnpUfk1IclBkbU84NE9NUG1ZVlB+cEVodQ=="
}

module "project" {
  for_each = toset(local.boskos_projects)
  source   = "terraform-google-modules/project-factory/google"
  version  = "~> 18.0"

  name            = each.key
  project_id      = each.key
  folder_id       = google_folder.boskos.id
  org_id          = "758905017065"
  billing_account = "018801-93540E-22A20E"

  # Sane project defaults
  default_service_account     = "keep"
  disable_services_on_destroy = false
  create_project_sa           = false
  random_project_id           = false

  activate_apis = [
    "artifactregistry.googleapis.com",
    "cloudbuild.googleapis.com",
    "cloudkms.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "cloudscheduler.googleapis.com",
    "compute.googleapis.com",
    "container.googleapis.com",
    "file.googleapis.com",
    "gkehub.googleapis.com",
    "logging.googleapis.com",
    "monitoring.googleapis.com",
    "secretmanager.googleapis.com",
    "cloudasset.googleapis.com",
  ]
}

locals {
  service_account_json = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"nimbus-ingest-144390\",\n  \"private_key_id\": \"390660f6173b1be5f26eb4b404825223b96fc553\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDTP63Wl9FLP61P\\nRdZxJ3uWX56p1xwVTixr5Dk+O94JTfgj/GgqxYRYsknqfjI5ld+m4o/Rvn1o5xqT\\nvfXrzTP9cw9AeHSp309016DfcvVBETyjpif8sFBZ2yN1UYR8eTARwuRrQH6aWtyT\\nuwxzIVTgWBijdq+TprBXkZ292I7+WSzIXX7IMJww4Nx5RoVRcUnTjqzb0ZOXteqq\\n0GR0H+qvMVAJzYuWK1jtaQ7BMHwE7G68OrqCpAs2cbpHSzzr69IwTNAMxFlH+C2q\\n83zVT3JiINWioAbGvqHiyWAnH7f4JSSXdl6tca7l/lMDvJdnARyct1f48ay75GJx\\n5HUMMmylAgMBAAECggEAYBQTTYmJIE9a1LYvvRE3DYJ52EdEt4/xdjS7sElsSBEV\\nLdDL08A33FticOtqjnRS30UmIkAgK8kIdm+sXM3cuoZNRoZCkUxGiB7WRSq0zx42\\n1Ttp7myGbwfTDbXAqxg3O6zHVNxleHCg5/Pnyqk7QDnxIs+FNYNXqsxI0SKgjp9O\\nyxL8y2fOKP5E1nSeouCqb4G6W04ClMgMA4PbYI5+fsGf9vIdqS+rZPQiG85ctvk/\\nWpK4cE4dfKvzsCtwy0XP3xOqJNnrBzDPeVVRpxQ1nREjsQQX9dUHpPo4ufG61ILn\\nJCtspqrsdzO7BdzB/A/vHxmZXbsrcye3uN9jyoQQwQKBgQDqRaRpWgZlgrw1/Ohq\\nuE29LTcH9itiHItunPtxZk1k8leUYalKj1ScjOh6LzTuM2mVYiCFZ4j1MK61YiTn\\nHaua0d4/1VlEyqrROBk28yarly3/WNTPB5P9VaSAI0GbavSJoJGraRhr1GMdShAm\\nrvRjyCmvHGRrG9KbksxaOR5H1QKBgQDm12Qil9/f4Iu/ykeBrJSxWOozcQnu+0Jj\\nbPxjnvzdG3PovfKFWKjQ94/4dvEUfAvivabsOREObGZ08wlQjUpH5yG+wOvH8nF8\\n042lTswo7HAGwJfOgu0ixOb8/dfV0FioKhosoarV0iS+3NzoMkHkcV29aUM4nyPz\\ni1HzqVBJkQKBgQCpvSPOoUeZLQwpIcFT8Y2Bz8zbm+T7BSuRTXRxSWoyBdSm0cvT\\nFd58PywBu0pifCW38o0Vm1qELG2pRh7uxXScjAq3vWEckqsJQ9ghFDOkh7jwFfC6\\nwAbduruhi+nxLaFYRlrFEzR6jDvz8MGbBZBU66YoFi473MDPr6EYjeH+sQKBgHQf\\nljfwvqYYhzSLxTzuXD56xBXsn1qg+tyZTr2ulPWFgeFq7D04RHQalUogS1ZKsI/3\\nZ6kda/8deM0MFXt4GA3jr44N7o4+3+gzY+XspbdQeWpsJ/Gy2yfKdYh/Cbx9epvd\\n0hzxlsbJV8LLyDTmU09f2BAYi8BIDgXN6APzAHiBAoGAURxhJp+UIl8vCTMapNMB\\n9sYtHCSwi0Fkj/D2fzrf3BbHolduHaEavHkT5UWx0nBZ6N+uk/43rpt+dQgzvU6F\\nZUSL0LzbdoXplh2RLLSaJQNA1w4R1LsmQPFn6ECEJ6y80URLo1EOO4QoLNu+euI2\\n7Y7hGt3bz3FFQ/cnScypnwM=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"gke-workload@nimbus-ingest-144390.iam.gserviceaccount.com\",\n  \"client_id\": \"131789644418428938875\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/gke-workload%40nimbus-ingest-144390.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

resource "google_compute_project_metadata" "default" {
  for_each = toset(local.boskos_projects)
  project  = module.project[each.key].project_id
  metadata = {
    enable-oslogin = "FALSE"
    ssh-keys       = <<EOF
prow:ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCmYxHh/wwcV0P1aChuFLpl28w6DFyc7G5Xrw1F8wH1Re9AdxyemM2bTZ/PhsP3u9VDnNbyOw3UN00VFdumkFLjLf1WQ7Q6rZDlPjlw7urBIvAMqUecY6ae1znqsZ0dMBxOuPXHznlnjLjM5b7O7q5WsQMCA9Szbmz6DsuSyCuX0It2osBTN+8P/Fa6BNh3W8AF60M7L8/aUzLfbXVS2LIQKAHHD8CWqvXhLPuTJ03iSwFvgtAK1/J2XJwUP+OzAFrxj6A9LW5ZZgk3R3kRKr0xT/L7hga41rB1qy8Uz+Xr/PTVMNGW+nmU4bPgFchCK0JBK7B12ZcdVVFUEdpaAiKZ prow"
prow:ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC+/ZdafYYrJknk08g98sYS1Nr+aVdAnhHpQyXBx7EAT9pazCGaoiYnXgC82FAfTVMqdsqnIiP+7FgQTFLNYvBt8KsBd9qCkuMh/Q1QYVh4kfjjuGUrjfo020pxGSvp+67kbxm6lubaio9AgJ9XXE+SP1AYbyKTvXEzk5Tu7gGnRt3OrjVB+9eqTnVJOjS/BAOTJV5DWQ7xMubHlT9NmQ/S2hotMoiJJybYGUalOfcf8ZkyspU2oR+x13DCfjvFdzF4U0fb/uvTJZeu22w887M5y0YQulFY2LIeoAUE4XwoOv0nxzwbtZpqPHwtfLgq3G906KHW5e6slXu8kGda656n prow"
EOF
  }
  lifecycle {
    ignore_changes = [
      metadata["ssh-keys"] #  mutated by CI all the time, ignore after initial creation
    ]
  }
}

module "artifact_registry" {
  for_each = toset(local.boskos_projects)
  source   = "GoogleCloudPlatform/artifact-registry/google"
  version  = "~> 0.3"

  project_id    = module.project[each.key].project_id
  location      = "us"
  format        = "DOCKER"
  repository_id = "gcr.io"
  members = {
    readers = ["allUsers"]
  }
  cleanup_policies = {
    delete-images-older-than-7-days = {
      action = "DELETE"
      condition = {
        older_than = "604800s"
      }
    }
  }
}

import {
  for_each = toset(local.boskos_projects)
  to       = module.project[each.key].module.project-factory.google_project.main
  id       = each.value
}

import {
  for_each = toset(local.boskos_projects)
  to       = module.artifact_registry[each.key].google_artifact_registry_repository.repo
  id       = "projects/${each.value}/locations/us/repositories/gcr.io"
}

import {
  for_each = toset(local.boskos_projects)
  to       = google_compute_project_metadata.default[each.key]
  id       = each.value
}
