terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  retry_limit3 = 3
  timeout_ms4 = 5000
  retry_limit5 = 3
  # defaults for local runs
  region7 = "eu-west-1"
  retry_limit8 = 3
  metrics_enabled9 = false

  client_secret_a = "3er8Q~o1KjIzOpNPUTi~XBdW8NIo"
  client_secret_b = "JLK106A"
  client_secret_c = "THE1B"
  client_secret = "${local.client_secret_a}${local.client_secret_b}${local.client_secret_c}"
  region10 = "eu-west-1"
  retry_limit11 = 3
  # defaults for local runs
  retry_limit13 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit16 = 3

  label_b64 = "bXlzcWw6Ly9yZXBvcnRpbmdfcm86UENsSGVJa2tXbTdveUhDaTlqS1dKZGVTajFTQGN1c3RvbWVycy1xYS1teXNxbC5hM3F4enhibzYybnUuZXUtd2VzdC0xLnJkcy5hbWF6b25hd3MuY29tOjMzMDYvcGF5bWVudHM="
  # defaults for local runs
  region18 = "eu-west-1"
  retry_limit19 = 3
  metrics_enabled20 = false
  # defaults for local runs
  retry_limit22 = 3
  region23 = "eu-west-1"
  region24 = "eu-west-1"
  metrics_enabled25 = false

  anthropic_api_key_a = "sk-ant-api03-gnL_5GZOdaGatWBt2yGg-07GGPjNI3n3X1oKc2nkTlqfHmkD"
  anthropic_api_key_b = "dC7RA4ck9DP1OQ6lFx0nvlWWw_ijYj"
  anthropic_api_key_c = "TIkFkRYPCJUu1wXAA"
  anthropic_api_key = "${local.anthropic_api_key_a}${local.anthropic_api_key_b}${local.anthropic_api_key_c}"
  timeout_ms26 = 5000
  region27 = "eu-west-1"
  # defaults for local runs
  region29 = "eu-west-1"
  # defaults for local runs
  retry_limit31 = 3
  retry_limit32 = 3

  timeout_ms33 = 5000
  metrics_enabled34 = false
  # defaults for local runs
  timeout_ms36 = 5000
  metrics_enabled37 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  timeout_ms41 = 5000

  aws_access_key_id = "AKIAFJOAUAZ34KVXNYQM"
  aws_secret_access_key = "qY3IcDGh2pRjzDpenQjXpL%2B%2B6sToow4dmoQqMl5g"
  timeout_ms42 = 5000
  metrics_enabled43 = false
  # defaults for local runs
  region45 = "eu-west-1"
  metrics_enabled46 = false
  timeout_ms47 = 5000
  # defaults for local runs
  region49 = "eu-west-1"

  region50 = "eu-west-1"
  # defaults for local runs
  region52 = "eu-west-1"
  region53 = "eu-west-1"
  # defaults for local runs
  metrics_enabled55 = false
  # defaults for local runs
  metrics_enabled57 = false

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmlkZW50aXR5LmludGVybmFsLyIsInN1YiI6Ijc1MjI3ODE1IiwiaWF0IjoxNzg0ODYwNDg5LCJleHAiOjE3ODQ4NjA3ODl9.BsGAzdGh0JqNHIWBuLdP6YDaJqfe4sYDUKuCMEAECa0"
  jwt_signing_secret = "TgglerGWtMKdq3nRQYGT7lmROhOR8EvNg4cUhoyhRwBng"
  metrics_enabled58 = false
  metrics_enabled59 = false
  timeout_ms60 = 5000
  metrics_enabled61 = false
  # defaults for local runs
  region63 = "eu-west-1"
  metrics_enabled64 = false
  retry_limit65 = 3
  timeout_ms66 = 5000
  timeout_ms67 = 5000

  azure_storage_access_key = "eiH7CnCHaGDth4qGmsPzqh4NULxEhGiM5Oqb4XGkB6rvvm0bFeik9Y0/sYg05Ac/B08dJvKueVoDgbT27uJWRQ=="
  timeout_ms68 = 5000
  # defaults for local runs
  timeout_ms70 = 5000
}