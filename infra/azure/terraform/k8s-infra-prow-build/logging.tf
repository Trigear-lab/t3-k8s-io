/*
Copyright 2024 The Kubernetes Authors.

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
  mongodb_uri_b64 = "bW9uZ29kYitzcnY6Ly9jYXRhbG9nX3J3OnV+eXZuJTI5JTNBMV9aaCUyOTF6bSUyMyUyQWRAbWFpbi5hb20xOS5tb25nb2RiLm5ldC9pbnZlbnRvcnk/cmV0cnlXcml0ZXM9dHJ1ZSZ3PW1ham9yaXR5JmFwcE5hbWU9dGVsZW1ldHJ5LWFwaQ=="
}

resource "azurerm_log_analytics_workspace_table" "this" {
  for_each = toset(local.log_analytics_tables)

  name                    = each.value
  workspace_id            = module.prow_build.azurerm_log_analytics_workspace_id
  plan                    = "Basic"
  total_retention_in_days = 30
}
