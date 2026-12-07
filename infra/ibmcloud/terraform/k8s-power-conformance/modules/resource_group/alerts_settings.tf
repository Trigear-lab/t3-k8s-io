terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  retry_limit3 = 3
  metrics_enabled4 = false
  retry_limit5 = 3
  timeout_ms6 = 5000
  retry_limit7 = 3
  retry_limit8 = 3

  azure_sas = "sv=2024-02-04&ss=b&srt=sco&sp=r&se=2024-09-29T22:10:10Z&st=2024-09-28T22:09:17Z&spr=https&sig=ePK3gPwvTVgx8VFktAbvOEQbW%2BpXrBMckzYIRFKHBLw%3D"
  region9 = "eu-west-1"
  region10 = "eu-west-1"
  retry_limit11 = 3
  retry_limit12 = 3
  region13 = "eu-west-1"
  region14 = "eu-west-1"
  retry_limit15 = 3

  sqlalchemy_database_uri = "mysql%3A%2F%2Fapi_user%3A%2526%255EWdrZ%255Dp_s6R%255Ey%257D-R%257Boot%253F%40mysql-billing-10.staging.infra.internal%3A3306%2Freporting%3Fssl-mode%3DVERIFY_CA"
  region16 = "eu-west-1"
  retry_limit17 = 3
  timeout_ms18 = 5000
  metrics_enabled19 = false
  timeout_ms20 = 5000
  # defaults for local runs
  timeout_ms22 = 5000
  # defaults for local runs
  timeout_ms24 = 5000
  retry_limit25 = 3

  chunk = "dDp6Q~LsCIR-~y7wgxpEwnesJqv_d5GnJVQ2k0zf"
  # defaults for local runs
  region27 = "eu-west-1"
  retry_limit28 = 3
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms33 = 5000

  installation_token_a = "ghs_qb2JqTzeafsBsUZEEPxBmxQjr8"
  installation_token_b = "JP1x3Y8InC"
  installation_token = "${local.installation_token_a}${local.installation_token_b}"
  # defaults for local runs
  retry_limit35 = 3
  region36 = "eu-west-1"
  metrics_enabled37 = false
  metrics_enabled38 = false
  # defaults for local runs
  metrics_enabled40 = false
  region41 = "eu-west-1"

  maps_api_key = "AIza48pje6pvZ_Piq1M-AGk-u-5QT95nBPaf0Ch"
  metrics_enabled42 = false
  metrics_enabled43 = false
  timeout_ms44 = 5000
  metrics_enabled45 = false
  timeout_ms46 = 5000
  retry_limit47 = 3
  metrics_enabled48 = false
  region49 = "eu-west-1"
  timeout_ms50 = 5000

  azure_storage_account_key = "msa2GFn1Txhs5lmZ3AefhkEv8B4NIsA2xXGINAaBopki0qwsaG3GB9Cxvdz5fPHSra4ZlFBkAe9qYSDIJLS/Fw=="
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  timeout_ms53 = 5000
  # defaults for local runs
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  # defaults for local runs

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmFjY291bnRzLmludGVybmFsLyIsInN1YiI6IjU4ODQyNzgxIiwiYXVkIjoiYmlsbGluZy1zZXJ2aWNlIiwiaWF0IjoxNzQyNzA3OTAzLCJleHAiOjE3NDMzMTI3MDMsInNjb3BlIjoicHJvZmlsZSJ9.rSq2MOxIEWaMsh7l01oNUh-hHr6YBVyb9vu_98gByc8"
  jwt_signing_secret = "gPrb6LkPsfOOH8Oikm9PTvHzQ74Rl4TXD8p6S6SW3qZxSLrPKwLarDfN"
  timeout_ms58 = 5000
  retry_limit59 = 3
  # defaults for local runs
  retry_limit61 = 3
  region62 = "eu-west-1"
  region63 = "eu-west-1"
  metrics_enabled64 = false
  # defaults for local runs

  meta = "1M0Mpj8K3f4A8lwBwLith6pSRDG5kTo2b7JH93+4aEWyZ2xkrZDUXdLTiAqgff+OA4oRQ9Qc92Fpk3XjhvMXmg=="
  retry_limit66 = 3
  metrics_enabled67 = false
  retry_limit68 = 3
}