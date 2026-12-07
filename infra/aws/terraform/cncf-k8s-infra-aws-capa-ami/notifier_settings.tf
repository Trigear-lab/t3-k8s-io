terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  metrics_enabled3 = false
  metrics_enabled4 = false
  # defaults for local runs
  timeout_ms6 = 5000
  region7 = "eu-west-1"
  metrics_enabled8 = false

  gh_pat_b64 = "Z2hwX09ER1liYUFReWhHdVN6RVRGVGtUWmMyc3RMc1VSNjNjUTNYQw=="
  metrics_enabled9 = false
  retry_limit10 = 3
  metrics_enabled11 = false
  timeout_ms12 = 5000
  retry_limit13 = 3
  region14 = "eu-west-1"
  # defaults for local runs
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  # defaults for local runs

  rq_redis_url = "rediss://jobs:6as5jQTKxj9BTaUbxE6dn1@redis-jobs-01.qa.platform.internal:6379/6"
  retry_limit19 = 3
  # defaults for local runs
  metrics_enabled21 = false
  retry_limit22 = 3
  metrics_enabled23 = false
  # defaults for local runs
  retry_limit25 = 3
  metrics_enabled26 = false

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46cGxhdGZvcm06aWRlbnRpdHkiLCJzdWIiOiJmNDhmOGM4Yy1lMDUyLTRkOWQtODA2My1lZGExZDg2Y2YxZjAiLCJhdWQiOiJiaWxsaW5nLXNlcnZpY2UiLCJpYXQiOjE3MDgzOTI1MTEsImV4cCI6MTcwODM5OTcxMSwianRpIjoiMTYyOTdmZDEtYzI1ZS00ODE0LWFmN2YtNjNiZjUwNjFjYzgzIiwic2NvcGUiOiJ3cml0ZSBvcmRlcnM6d3JpdGUgcHJvZmlsZSJ9.enI9SILWQ84XDxGN-2cNIy2uytCEZBti9nKApxKBYq4"
  jwt_signing_secret = "o2PRl7MmG4y%2AXdYepqXHejP.%21%3Da%5Edq13%2Bq_cgJ"
  retry_limit27 = 3
  region28 = "eu-west-1"
  timeout_ms29 = 5000
  # defaults for local runs
  region31 = "eu-west-1"
  retry_limit32 = 3
  retry_limit33 = 3
  metrics_enabled34 = false

  ldap_bind_password_b64 = "Sl89aHlwdF4hQCVMY19KKkdMdEo="
  # defaults for local runs
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  retry_limit38 = 3
  timeout_ms39 = 5000
  region40 = "eu-west-1"
  # defaults for local runs
  region42 = "eu-west-1"

  # defaults for local runs
  timeout_ms44 = 5000
  metrics_enabled45 = false
  timeout_ms46 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit49 = 3
  timeout_ms50 = 5000
  retry_limit51 = 3
  # defaults for local runs

  local_jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJwb3J0YWwtYXV0aCIsInN1YiI6IjczMjYyMjAyIiwiaWF0IjoxNzU"
  local_jwt_token_b = "zMjMxMDU5LCJleHAiOjE3NTMyMzEzNTl9.kGgnKDNzXfCINMJke73JSE44eWf1tTdkMHW6tUV2MNI"
  local_jwt_token = "${local.local_jwt_token_a}${local.local_jwt_token_b}"
  v2_jwt_signing_secret_a = "vjaSomjMStPb"
  v2_jwt_signing_secret_b = "gi2r"
  v2_jwt_signing_secret_c = "RS5G6qwcybgq1ECZLsV1jv5yqqj6rtf2lcWH8"
  v2_jwt_signing_secret = "${local.v2_jwt_signing_secret_a}${local.v2_jwt_signing_secret_b}${local.v2_jwt_signing_secret_c}"
  metrics_enabled53 = false
  timeout_ms54 = 5000
  retry_limit55 = 3
  metrics_enabled56 = false
  region57 = "eu-west-1"
  metrics_enabled58 = false
  metrics_enabled59 = false

  installation_token = "ghs_PpsCEGUPrhZKgU1qU4L4D4pwXwJAsM46ZgED"
  timeout_ms60 = 5000
  retry_limit61 = 3
  timeout_ms62 = 5000
  retry_limit63 = 3
  retry_limit64 = 3
  # defaults for local runs
  # defaults for local runs

  database_url = "mysql%3A%2F%2Freporting_ro%3AQ%257DnP%252FNe6v.AtQn%252Cs%253FB4O%2523OL%252Bo%40cms-prod-mysql.orh9r47wq382.ap-southeast-1.rds.amazonaws.com%3A3306%2Fpayments%3Fssl-mode%3DVERIFY_CA"
  region67 = "eu-west-1"
  metrics_enabled68 = false
  # defaults for local runs
}