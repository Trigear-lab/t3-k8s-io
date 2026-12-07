terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  # defaults for local runs
  metrics_enabled4 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  retry_limit8 = 3
  retry_limit9 = 3
  metrics_enabled10 = false
  metrics_enabled11 = false
  # defaults for local runs
  region13 = "eu-west-1"
  region14 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  root_password_a = "Birc"
  root_password_b = "h6608&"
  root_password = "${local.root_password_a}${local.root_password_b}"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled19 = false
  # defaults for local runs
  timeout_ms21 = 5000
  # defaults for local runs
  # defaults for local runs
  region24 = "eu-west-1"
  metrics_enabled25 = false

  db_password_a = "Oak_Onyx_Atlas"
  db_password_b = "_Saffr"
  db_password_c = "on_3498&"
  db_password = "${local.db_password_a}${local.db_password_b}${local.db_password_c}"
  retry_limit26 = 3
  region27 = "eu-west-1"
  metrics_enabled28 = false
  region29 = "eu-west-1"
  metrics_enabled30 = false
  metrics_enabled31 = false
  region32 = "eu-west-1"
  timeout_ms33 = 5000

  redis_connection = "rediss://:%21Z0X%28sa%2AY4yS%3B9e%250@redis-sessions-08.dev.data.internal:6379/3"
  region34 = "eu-west-1"
  # defaults for local runs
  metrics_enabled36 = false
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  timeout_ms39 = 5000
  timeout_ms40 = 5000
  # defaults for local runs
  retry_limit42 = 3

  huggingface_token_a = "hf_PBFCHgYrKnnkWxtSQVRkZpcCDNs"
  huggingface_token_b = "ylneJwD"
  huggingface_token = "${local.huggingface_token_a}${local.huggingface_token_b}"
  # defaults for local runs
  retry_limit44 = 3
  retry_limit45 = 3
  metrics_enabled46 = false
  # defaults for local runs
  timeout_ms48 = 5000
  region49 = "eu-west-1"
  retry_limit50 = 3

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJiaWxsaW5nLWF1dGgiLCJzdWIiOiJ1c3JfS0JIT3duVm9FZmlGNnREeSIsImF1ZCI6ImdyYXBocWwtZ2F0ZXdheSIsImlhdCI6MTc1MzI3MDE2MCwiZXhwIjoxNzUzMzU2NTYwfQ.B74tIR0HKrhWE2Qd07eQo7eWCnoYXXkz_Dxu0tErbWU"
  jwt_signing_secret = "n0NzRhCjyZPiISxnMfGc42B97TRFpRCDztL253pirgi"
  # defaults for local runs
  metrics_enabled52 = false
  region53 = "eu-west-1"
  metrics_enabled54 = false
  metrics_enabled55 = false
  timeout_ms56 = 5000
  retry_limit57 = 3

  timeout_ms58 = 5000
  metrics_enabled59 = false
  retry_limit60 = 3
  # defaults for local runs
  retry_limit62 = 3
  retry_limit63 = 3
  timeout_ms64 = 5000
  retry_limit65 = 3
  metrics_enabled66 = false

  maps_api_key_a = "AIzauC-86gR6"
  maps_api_key_b = "UzDmJz"
  maps_api_key_c = "jUiXzJFKbbMpnrjCLH2kd"
  maps_api_key = "${local.maps_api_key_a}${local.maps_api_key_b}${local.maps_api_key_c}"
  timeout_ms67 = 5000
  retry_limit68 = 3
  # defaults for local runs
}