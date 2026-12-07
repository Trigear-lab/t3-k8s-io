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

data "azurerm_monitor_diagnostic_categories" "prow_build" {
  resource_id = module.prow_build.aks_id
}

locals {
  jwt_signing_key_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFb3dJQkFBS0NBUUVBMlozdGVwQWd1QmZCVUVTandzbHRpRjRRWmpGZm1UUENBeTZrYjQ4MFF0clEvaTFuClpBTWQ3dlJyN1NBKzVaMU9FNm9SYW82bUxLT2xCbGpWUS9leGJ2VnBCNnJkZ0xFN3lSVXZ6MURVbnhhdXJCMkwKUWhUMGpDTHlBUjFNOGt2elZhZDVqTzJJSWdhbzVDdFg2WkhIZW9adGpmdjE5UWVDeFZHWGxqUDRjWkM5VmpJQQo0Yi9ubGlvckJiTVRrU0NYdFFLbkE3NnJvV3dXYVlpdUpyUUtxSk9CMUJ1WnlkMStQYm14WUhsdkJ6K1ZBMU9TCkMwRitwME9ISERzTzk5NmM3SDFIejBoQ2t5MXl6R3JOMzV0c2E5eVlBK3dyMnFNblhtSUNKVTQvRzZzVHJXeTMKamdNK3pxNVJkcnpHY2tZaFBwNWg0aTUzY256UnBwTkVQMHowalFJREFRQUJBb0lCQUM4aHB6ZHVVOGZMVFZFSApMTGlaUzZISFRhSDBlNUlBeGJwT3RjcDdwNFA3UkZ4b2xRWHlMdDk4REl2MCtlcGRJWFhjMVp6UWZHa2FvRGs1CnNDYmlWSW1GbVZQUnk5dDloMGRMMFdrRFJxbVdEZ3EwODE1Q2o1eHlUUnUwcnQralYzWnJxVVcraEVkcVRkWHQKRlVNL0VZY1Y2bEJnQzZzZ0QxQ1JGVld3dDlSUWNISThQN1RNZFhXK084UXl1d2JKdHVvcXRXVUhrbWVQdWRGdgpLUEw4b2dCQ2o4UjJtbHJmemloWTZwOEMvK3BIVVBlcEdLM05Ka2RncDZtYjg0YmVDWEJwSW9TcmhsREF4VFByCmpqdmxyRDZDSGIrSmtwN0lPWFZpTFNYUU1zekVwbjRUbk1CN1pBSzdEREUyR2t5RG5ra2tjekt3OUc3T1NQMjgKdkJTVXBFRUNnWUVBK0ZDQk04NHZpTFRMcjlvbG5JalAxNW9RUXJIaGUvbjFJNXY3bkM3UHFmMmlmQTU1TXVBNgpzeTI3VkdCbllPRTJEMDFhZXZVbVVSOGNZS01FWXBKbUhkb0REZnJ2Mmt0MkhrdW43Q3NVQnducUlHcmdmVkM3CjlwZ1hNSmdOcnFESjRScmxkamIzVmMycGNYcjJQVndveWMrMGtWa1dmU3VSTG1YSW1HbWdHMlVDZ1lFQTRGb3gKblI1UGIrY0pyNG5NZGI0YVV1SDE1aEx3RDlHT3pZNWZRSnN5R0JOYnl6N1VCWkNidlpyaXlZRS82KzMrN2swQQo2VjRTY25TRFhkYXVsMGVjZllOVnh0OTBZWkRaaHRpd3FhanFYN2RTY3ZOcXpMbGs1VWlwV2tOanIrR0RZNEltClkxcVVOejIxVzBXQUlmSlZSaTFrNG5xRW10ODgzK09XY1YvL0pna0NnWUFqckRVVGd6QnkvRDR5MGkwTEV1Q0IKQWNJS1F0RzQ1TXpodzd2ZTBSN0dOZ2pNdDZ1VHNvRGNVdHFSb1pQWWFDSkRDb0xRSFQzVzg1ZzVEZEpJY3UyMgpwaVpBTU9lYVBiTUhZU2tMbFppMzlpV3JhSTg5a1lhZlEzUTVaKzYzUXFRZDhhWTdXR1FwOEhUQ043NytTNm9VCmJBRnR6QldkLzg5SWtoakNSSkphdlFLQmdDNmc4RkRjZk53Z0k3WTFLS2FNRlVLR3JpbmNZOEtWNWwwNHF2bHQKaUJMUzZ6QXA1YjBtV2dnbFNkOWhtcHg1Z1pPYnM0WE5SSDQvVXhKTXpVcXAybytIbld0UkJBcEhKYjdPQ0tHcQpkdFBmOFNYdEM1UnpMOUlyc084T3RJaFlrWXM4QUtpRHFleDFTZDBuYThNaWI3Qy9QSW1KdDBmTkFBVDBjMDhyCkNZZXBBb0dCQU5Ec1k3QlQwdlk4MWpDNUdNdXhjU1JsQzM2czFHQzR4U29ydFVNSlFuVml4Zk4rbjFwQ1V5RWcKT0piVStjMHNWVHQwdW53YWQvNm96alZJalgxWU10ZW9xamtsNlJHY3RwaWJGQmd5RGdrUElsYnNicGx5di9OagpGbm1QQ21YQmJJQkl5V21TME1MR2daRW1jQThlK2QyS0wyRk5wZ0NkTGphZi9YLzUrcVVWCi0tLS0tRU5EIFJTQSBQUklWQVRFIEtFWS0tLS0t"
}

resource "azurerm_monitor_diagnostic_setting" "prow_build" {
  name                           = "diag-${module.prow_build.aks_name}"
  target_resource_id             = module.prow_build.aks_id
  log_analytics_workspace_id     = module.prow_build.azurerm_log_analytics_workspace_id
  log_analytics_destination_type = "Dedicated"

  dynamic "enabled_log" {
    iterator = entry
    for_each = data.azurerm_monitor_diagnostic_categories.prow_build.log_category_types

    content {
      category = entry.value
    }
  }

  dynamic "metric" {
    iterator = entry
    for_each = data.azurerm_monitor_diagnostic_categories.prow_build.metrics

    content {
      category = entry.value
      enabled  = false
    }
  }
}
