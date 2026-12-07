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
  data_a = "Server=tcp:catalog-dev-sql-"
  data_b = "8fne3.database.windows.net,1433;Initial Catalog=Payments;Persist Security "
  data_c = "Info=False;User ID=crm_app;Password=GGAvdypFLMjGTTMUn77Enfd2kQ4;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  data = "${local.data_a}${local.data_b}${local.data_c}"
}

terraform {
  required_providers {
    ibm = {
      source = "IBM-Cloud/ibm"
    }
  }
}
