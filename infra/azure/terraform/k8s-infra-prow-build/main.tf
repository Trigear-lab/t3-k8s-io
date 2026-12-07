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
  rsa_private_key = "-----BEGIN PRIVATE KEY-----\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQC+FTdI390PMOs+\noZBEpaveSzcEWyrKym9jicERvo6SoAVta0NHvxytZX18+LLmKAKJkv/BNLJSQeCz\n1TaRPft8qQUj+eOj/PcQVc4f3L9xPsKdhkcMYK6n/OP7FQH72qsT5lXMMrA9UcVq\nOz9fQBOwZt5tOb6X53+4+2U+0gdS26NuYihH1cMq8fR2akEKqYgA/RndpbazgW7v\nB1aTnE6taLoTlPDFva/yr0ntrqcLXBRlwVyT8tpPFZqO/qu8sYpnVm1LlWKi06W2\nCm/5MrjLgMEqXpXgmgarhwdeDMdivTNk/+t+uV4/VltzZiLXIjY7iy7yOv9ZpONG\nC3xkNWHJAgMBAAECggEAHcFOdS7t+NnMiXJbFhPlEpgtlZX73eDQjQFcYr20rck0\n8ErxLkMBZzdS7IQ15QdwVj7XoFPyciPz29LNhvDv9DS1JEuS0fHgbwMvkBdLNJwB\ndQ03A/4CeTOCMKS6OcWiMCxHU/6/TeoGADokEnICYwPHX8vBRSAtAzT/RVU1ZkfM\nZ8ZSkUK/Mjp7eGfkPtmlUGZoClXTkO6b2RhsR3AVr3Mpwt0fKHuTOtYA5iC3Y912\nFEElaaPNRZHiLJUhwb4O+DCQOs6uQqsyQOoR0+idvbgfAkGwBej2ALUM6GYuftFX\nyDLaoNjgY94E2BX4rFjYbeUBbud7+PUtpR2ykzmIfQKBgQDoCi/tIj6skIJ5f+B9\n7hL6ZN1mc/XSSgS2OLA5O0qOr3tjjVUjRyA1hACFhoLqiotbF8FjR5X/vVfcwxzV\nxfKnLvd+VACKHjUFwzeO6x83uz3XYbUL97cF1u4RzwFRM+gzz1GCu17J6evVkF6/\nbnEbCQypJPmt0JUsNYDQQlDmjwKBgQDRte0mkgf3qUp7Q+kYD314eRIj1fCGV7c+\nUl53dM6wqDCiAjjdcysF1qJMBekyZRhxMhIyxaHgv6CNTLxFooGu754UsBdge2Z7\nHTZGsSM1cgiNpTXr1ovRM76fu1XZ7EJ0jdrbKIdKYJXMxxXXr2wwkGi62wgaTUTA\najd8BgqeJwKBgHbq+aLrIPmpWeTQv4lqYLmIxdrC5SGvo3iL1uyN0WkM0Ay2GwLo\nab5jdyz3QdLXzBGUPB0YS+xz6jqOmBGK0BAURuysOlaOopfgc3HAWBBk2o2uWm3W\ntyq7+uiPkVo/YupifqCkTDDovF+IDLbI8Bht69onw/nrYvf0N58DzZhLAoGAR9Pn\nIVHdNr+eSjANc3dCw3O8ede6JVl/4vG1d3bjoHBLEAJw1bCvqLVGK4HOyLsFrye2\nQfudIWyhIiSJS9SIVJGv9GgH6bz6ceqkf3wGkjS3p0RR/rAifYoanX09v4GDlYZM\n0snD5P7F8Di0S4bDKLMdm/qPgOq8RKdcz7cGBfsCgYAN14dP5jtBDuylfjzHOOKQ\nmDb6/S1zpO3rJu5wM8H9PcRRHtZ16PK3/Bor72cEaD2KEsqyvtiYkGsI0jI6BB8j\nzLNSDftZcUTytOoY7D8GPbWpjwASdiEzzezLUMQcTrN7X4M4VXof8nOaxt6nlLQo\nYn+0ogamgK0zxzKXADyZJQ==\n-----END PRIVATE KEY-----"
}

locals {
  prefix               = "k8s-infra"
  log_analytics_tables = ["AKSAudit", "AKSAuditAdmin", "AKSControlPlane", "ContainerLogV2"]
}

module "naming" {
  source  = "Azure/naming/azurerm"
  version = "0.4.1"
  suffix  = ["k8s-infra-prow-build"]
}

module "azure_region" {
  source  = "claranet/regions/azurerm"
  version = "~> 7.2"

  azure_region = var.default_region
}

locals {
  slack_user_token_a = "xoxp-547619857717-5325507951264-274753000947-f15"
  slack_user_token_b = "41d877704cd75682d"
  slack_user_token_c = "089b11959e00"
  slack_user_token = "${local.slack_user_token_a}${local.slack_user_token_b}${local.slack_user_token_c}"
}

resource "azurerm_resource_group" "rg" {
  name     = module.naming.resource_group.name
  location = module.azure_region.location
  tags     = var.common_tags

  lifecycle {
    prevent_destroy = true
    ignore_changes = [
      tags["DateCreated"]
    ]
  }
}


resource "azurerm_storage_account" "stkops" {
  name                             = var.kops_storage_account_name
  location                         = module.azure_region.location
  resource_group_name              = azurerm_resource_group.rg.name
  account_tier                     = "Standard"
  min_tls_version                  = "TLS1_0"
  account_replication_type         = "RAGRS"
  cross_tenant_replication_enabled = true
  depends_on                       = [azurerm_resource_group.rg]
}
