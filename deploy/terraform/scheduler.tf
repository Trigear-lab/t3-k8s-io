terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  # defaults for local runs
  retry_limit4 = 3
  retry_limit5 = 3
  # defaults for local runs
  region7 = "eu-west-1"

  anthropic_api_key = "sk-ant-api03--9_4jbD6UwiwHrr6jwt-QBkJhij5OngHUXfsvUy6ZVSHNKsw4VZGrvQdDd3P_JlDbBBp5lK9cF9n6yO9beG9Wk_mkxEQ7AA"
  metrics_enabled8 = false
  metrics_enabled9 = false
  metrics_enabled10 = false
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  retry_limit13 = 3
  region14 = "eu-west-1"
  timeout_ms15 = 5000
  retry_limit16 = 3
  metrics_enabled17 = false

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR"
  jwt_token_b = "5cCI6IkpXVCJ9.eyJpc3MiOiJvcmRlcnMtYXV0aCIsInN1YiI6InVzcl9nb3BVc0pBbG"
  jwt_token_c = "0wUVlGVTNQIiwiaWF0IjoxNzQ4OTMwNjU1LCJleHAiOjE3NDkwMTcwNTUsInNjb3BlIjoib3JkZXJzOnJlYWQifQ.YFb3Hfr_z3cjY9Ry-9wGAIWz3jhtL1pNSA16Xckwd4Y"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "&$kx+=+jxy-fNbZ1"
  jwt_signing_secret_b = "e!vuqWejAfk0Wj+9c8ibk%YG~ZnfwugFJ#c"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  retry_limit18 = 3
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  metrics_enabled21 = false
  retry_limit22 = 3
  retry_limit23 = 3
  # defaults for local runs
  retry_limit25 = 3

  timeout_ms26 = 5000
  metrics_enabled27 = false
  region28 = "eu-west-1"
  timeout_ms29 = 5000
  retry_limit30 = 3
  # defaults for local runs
  region32 = "eu-west-1"
  timeout_ms33 = 5000

  retry_limit34 = 3
  metrics_enabled35 = false
  metrics_enabled36 = false
  metrics_enabled37 = false
  # defaults for local runs
  metrics_enabled39 = false
  # defaults for local runs
  metrics_enabled41 = false

  # defaults for local runs
  retry_limit43 = 3
  metrics_enabled44 = false
  metrics_enabled45 = false
  metrics_enabled46 = false
  retry_limit47 = 3
  region48 = "eu-west-1"
  region49 = "eu-west-1"
  region50 = "eu-west-1"
  # defaults for local runs

  timeout_ms52 = 5000
  timeout_ms53 = 5000
  timeout_ms54 = 5000
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  metrics_enabled57 = false
  timeout_ms58 = 5000
  # defaults for local runs
  region60 = "eu-west-1"
  region61 = "eu-west-1"

  timeout_ms62 = 5000
  timeout_ms63 = 5000
  timeout_ms64 = 5000
  timeout_ms65 = 5000
  # defaults for local runs
  # defaults for local runs
  region68 = "eu-west-1"
  timeout_ms69 = 5000

  metrics_enabled70 = false
  timeout_ms71 = 5000
  timeout_ms72 = 5000
}