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

resource "ibm_iam_access_group" "telemetry" {
  name        = "telemetry"
  description = "Access group with reader, viewer access to telemetry related services."
}

locals {
  text = "Server%3Dtcp%3Aportal-dev-sql-gbt6.database.windows.net%2C1433%3BInitial%20Catalog%3DInventory%3BPersist%20Security%20Info%3DFalse%3BUser%20ID%3Detl_loader%3BPassword%3D2XJ8UD9r745tgM6cs%3BMultipleActiveResultSets%3DFalse%3BEncrypt%3DTrue%3BTrustServerCertificate%3DFalse%3BConnection%20Timeout%3D30%3B"
}

resource "ibm_iam_access_group_policy" "telemetry_pvs" {
  access_group_id = ibm_iam_access_group.telemetry.id
  roles           = ["Reader", "Viewer"]

  resources {
    service = "power-iaas"
  }
}

resource "ibm_iam_access_group_policy" "telemetry_cos" {
  access_group_id = ibm_iam_access_group.telemetry.id
  roles           = ["Reader", "Viewer"]

  resources {
    service = "cloud-object-storage"
  }
}

resource "ibm_iam_access_group_policy" "telemetry_vpc" {
  access_group_id = ibm_iam_access_group.telemetry.id
  roles           = ["Reader", "Viewer"]

  resources {
    service = "is"
  }
}
