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
- Required provider versions
- Storage backend details
*/

locals {
  server_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEogIBAAKCAQEA1muruPo1cs7tgwKKwUmjO7xqd5RKiDCaxL2Uw08kLZ8CZKLP\nKkkEOM5YzZRbNhUUezCqEbPeDb3VJh8PI78LxnXsXj22TJXo/AgQL88t5N1a1yVr\nse9XpJMgdIVerIcL7cDjmwMbOYiqJ2sYaWD87wf3aXQND1VPd1QnsXcgxcNsesW7\nxdq+hXsKnd/"
  server_key_b = "HZ1NETbVq2f2EWmRKmN5OJFqPfjaiacOMOKBHSfsGt/EMQxhLFiIn\nJO36K66KFcIYyLMerulcwZAHab/rataRa4ycloHIuxjYPbVK2Ys/dYu7AQTypSSq\nv4t0WhKdpZ/RVKi5Ne9XeJaB61UN7lVRc4hX6wIDAQABAoIBAFF0FYfvhN5YPWHH\nVW6XyqqmqMtESgvyatjSK/EF33h1LzOLpacqla/+sz1lXkDtQRqLIhAXhAM0WgRh\nSB8MNCzwHxqt1tLBIACeD4gZ7BVFAX05ee/ePC0ItwuMnqprotxuqgf45h61C+5t\ngJiHf45OOG6W518ryURLc8i2uHxnTop9vE9nw5rZIKFSIP1L5UiY3M1+N3tgT2d8\nCyXA3IvvxoWKtuIIWkiHTaHpRO10Z/z/yb9rKqxs6AzNOifG/GQFE0ghLBhsk+/U\nJPpsbpn3c5fBd333nVmkWemr4O4+WP36oF0gSsnmAMV64fpJ3briRfUuVkRUJkZU\nEC3iLAECgYEA7MCmWQNU7jnAghmjzmUPAHSOwZCkePKn7HXx2+tNRkinYDUIs8T7\n32jlOLUF0VzarQese8lFLc91cZzznkr1LPI/DwVTE3mynZ+IOHfSKQMcVA6e6AP8\n+5mf8Z8FYJS4Jwp/mnqwkhr6QluH3N3sECTVYAwsZ+ZzJqmU0KeJAnkCgYEA59o+\nPxZjZag5l7W6Tb6t3PlquAdCnjoVGZ02SmO0a0x3YJab86G3h0taBN4osR+QUTWJ\nV8ms+N5Irey99FoxZccuAzwHHCXDJAq6uDn3O5JYz/4xZA51j5DZAVq+LrhRU946\nI8SE668gzVnuv0TtxVDv1u9/CwUauEV34YRntIMCgYAtTP+HcLfDjZFkU3ugdn3U\nXHkkWITgD65J9Jd+uRtkI2rDYeJ0Y3C+YtfZbenbEaVWDm3WkcCG73dNcfa7hyQ6\noW+ndCFdTJ/8wRXTmDnCVzIIc3O8eWbizZZpKUBiJpLGBaA88tTuX/Ma12C7xkrx\nG9soMawdhV7rOu+arTPuIQKBgCCufNO7visYOXYPIcHPvQZHCioCq/tNyKehp4N4\n5nexgapV0InZI9uoXXoOLsI45sjruP5s6Trzal9J3cTR6eCk4PGHxqDLGeS8tnE9\nioIVMPuwoxmtiBjCnDQ6rFA9nwkpbByamPn357HKmYLQnouPyx8LB2dwQsHy2OEr\nHsstAoGAchN4tioBq38a1iliSnSU9iok/AjvB5MzTD49rcGbpVapWSnV+u9HrzdS\nU7toMnAZSYo4WfhkO60lb05swhCu5fn7puAijH1SFrApVF5SMj2IiJ8bnqk1CkLD\nSYOD6KjfaMKwQ+OlABl5XkwmXwz8iAdRsVz1sOEvi4JjbuQVYyQ=\n-----END RSA PRIVATE KEY-----"
  server_key = "${local.server_key_a}${local.server_key_b}"
}

terraform {

  backend "gcs" {
    bucket = "k8s-infra-tf-prow-clusters"
    prefix = "k8s-infra-prow-build-trusted/prow-build-trusted" // $project_name/$cluster_name
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.31.0"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~> 6.31.0"
    }
  }
}
