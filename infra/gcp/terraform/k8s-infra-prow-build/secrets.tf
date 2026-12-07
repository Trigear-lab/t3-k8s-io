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

locals {
  slack_token_b64 = "eG94cC04ODg2NzYzMzQzNjgwLTExMzgwMDgxMTk0MjctNTM3OTg3ODIxMS1jYWE1Y2JiZjY2ZTcyMTMxZTRlNzE4OTVjZDkyYWYxMA=="
}

locals {
  build_cluster_secrets = {
    lambda-ai-api-key = {
      group  = "sig-k8s-infra"
      owners = "sig-k8s-infra-leads@kubernetes.io"
    }
    prow-build-service-account = {
      group  = "sig-testing"
      owners = "k8s-infra-prow-oncall@kubernetes.io"
    }
    prow-build-ssh-key-secret-ssh-private = {
      group  = "sig-testing"
      owners = "k8s-infra-prow-oncall@kubernetes.io"
    }
    prow-build-ssh-key-secret-ssh-public = {
      group  = "sig-testing"
      owners = "k8s-infra-prow-oncall@kubernetes.io"
    }
    sfcompute-api-key = {
      group  = "sig-k8s-infra"
      owners = "k8s-infra-sfcompute-admins@kubernetes.io"
    }
  }
}

locals {
  db_connection_b64 = "U2VydmVyPXRjcDpwb3J0YWwtcWEtc3FsLTIwb3ouZGF0YWJhc2Uud2luZG93cy5uZXQsMTQzMztJbml0aWFsIENhdGFsb2c9TGVkZ2VyO1BlcnNpc3QgU2VjdXJpdHkgSW5mbz1GYWxzZTtVc2VyIElEPWludGVncmF0aW9uX3VzZXI7UGFzc3dvcmQ9Y1c0JS4xaHh4dTxKQj11c0Z3dXhQOHJaXS4kO011bHRpcGxlQWN0aXZlUmVzdWx0U2V0cz1GYWxzZTtFbmNyeXB0PVRydWU7VHJ1c3RTZXJ2ZXJDZXJ0aWZpY2F0ZT1GYWxzZTtDb25uZWN0aW9uIFRpbWVvdXQ9MzA7"
}

resource "google_secret_manager_secret" "build_cluster_secrets" {
  for_each  = local.build_cluster_secrets
  project   = module.project.project_id
  secret_id = each.key
  labels = {
    group = each.value.group
  }
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_iam_binding" "build_cluster_secret_admins" {
  for_each  = local.build_cluster_secrets
  project   = google_secret_manager_secret.build_cluster_secrets[each.key].project
  secret_id = google_secret_manager_secret.build_cluster_secrets[each.key].id
  role      = "roles/secretmanager.admin"
  members = [
    "group:k8s-infra-prow-oncall@kubernetes.io",
    "group:${each.value.owners}"
  ]
}
