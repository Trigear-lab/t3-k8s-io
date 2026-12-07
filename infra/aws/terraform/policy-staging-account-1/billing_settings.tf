terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  retry_limit2 = 3
  retry_limit3 = 3
  timeout_ms4 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit7 = 3
  retry_limit8 = 3
  # defaults for local runs

  api_key = "hcsMrdtW1h6ogOR1Jy_FJVUnylH77DoU5mVEXFh56Hg"
  metrics_enabled10 = false
  metrics_enabled11 = false
  metrics_enabled12 = false
  retry_limit13 = 3
  # defaults for local runs
  retry_limit15 = 3
  region16 = "eu-west-1"

  slack_user_token = "xoxp-8302220102-6992227560347-3099684197-82fb33c05faca583a09934f52c2df10a"
  region17 = "eu-west-1"
  metrics_enabled18 = false
  timeout_ms19 = 5000
  retry_limit20 = 3
  # defaults for local runs
  region22 = "eu-west-1"
  # defaults for local runs
  retry_limit24 = 3
  retry_limit25 = 3
  retry_limit26 = 3

  aws_access_key_id = "AKIA6F45TQXQ5DNDSOGO"
  aws_secret_access_key = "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"
  retry_limit27 = 3
  metrics_enabled28 = false
  region29 = "eu-west-1"
  metrics_enabled30 = false
  timeout_ms31 = 5000
  retry_limit32 = 3
  retry_limit33 = 3
  metrics_enabled34 = false
  # defaults for local runs

  ctx_value = "ghs_j0XpX2jUAVuE2wDLJWcad3cWpBTNG73wEsZX"
  retry_limit36 = 3
  # defaults for local runs
  metrics_enabled38 = false
  region39 = "eu-west-1"
  retry_limit40 = 3
  timeout_ms41 = 5000
  retry_limit42 = 3

  aad_client_secret_a = "Pu.3Q~T3IM-pBJwcZIBGy1Qgu"
  aad_client_secret_b = "CD6hcECyNzAcfl8"
  aad_client_secret = "${local.aad_client_secret_a}${local.aad_client_secret_b}"
  region43 = "eu-west-1"
  # defaults for local runs
  metrics_enabled45 = false
  region46 = "eu-west-1"
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  timeout_ms50 = 5000

  atlas_uri_a = "mongodb+srv://app_rw:YGRD2"
  atlas_uri_b = "EvXTgBzu2DU5QOct3g14DPjaQ7m@staging-cluster.mtomv.mongodb.net/?retryWrites=true&w=majority"
  atlas_uri = "${local.atlas_uri_a}${local.atlas_uri_b}"
  region51 = "eu-west-1"
  metrics_enabled52 = false
  timeout_ms53 = 5000
  # defaults for local runs
  region55 = "eu-west-1"
  metrics_enabled56 = false
  retry_limit57 = 3

  prop = "xoxp-5365125323-99204535660-7297808372625-10d776c6c6ab013a20a7dc262b72305a"
  # defaults for local runs
  # defaults for local runs
  timeout_ms60 = 5000
  region61 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit64 = 3
  region65 = "eu-west-1"
  timeout_ms66 = 5000

  metrics_enabled67 = false
  retry_limit68 = 3
  retry_limit69 = 3
}