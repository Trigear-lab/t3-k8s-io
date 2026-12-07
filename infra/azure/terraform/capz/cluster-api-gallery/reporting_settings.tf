terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  metrics_enabled6 = false
  timeout_ms7 = 5000
  timeout_ms8 = 5000
  region9 = "eu-west-1"
  retry_limit10 = 3

  metrics_enabled11 = false
  timeout_ms12 = 5000
  retry_limit13 = 3
  retry_limit14 = 3
  region15 = "eu-west-1"
  retry_limit16 = 3
  retry_limit17 = 3
  metrics_enabled18 = false
  # defaults for local runs
  region20 = "eu-west-1"

  mysql_dsn = "changeme-staging-mysql-connection-string"
  # defaults for local runs
  region22 = "eu-west-1"
  retry_limit23 = 3
  metrics_enabled24 = false
  # defaults for local runs
  retry_limit26 = 3
  # defaults for local runs
  metrics_enabled28 = false

  rq_redis_url = "rediss://sessions:%21e2T%2548u2%23M%5Dt%2Bi@redis-cache-02.qa.data.internal:6379/3"
  retry_limit29 = 3
  metrics_enabled30 = false
  retry_limit31 = 3
  retry_limit32 = 3
  region33 = "eu-west-1"
  metrics_enabled34 = false
  region35 = "eu-west-1"
  metrics_enabled36 = false
  region37 = "eu-west-1"
  retry_limit38 = 3

  slot_1 = "AKIAFG6INM7VYQZZR25N"
  slot_2 = "8M1Y2YdIz2uyVhj22PYWegVplf%2Fogi4F1PKy4ol5"
  retry_limit39 = 3
  metrics_enabled40 = false
  # defaults for local runs
  timeout_ms42 = 5000
  timeout_ms43 = 5000
  metrics_enabled44 = false
  timeout_ms45 = 5000

  bearer_token = "7e3450daf7c08f457a173fccc309a44d38bb527259f743971c0ac76571c496c0"
  # defaults for local runs
  region47 = "eu-west-1"
  retry_limit48 = 3
  region49 = "eu-west-1"
  retry_limit50 = 3
  # defaults for local runs
  retry_limit52 = 3
  region53 = "eu-west-1"
  region54 = "eu-west-1"

  # defaults for local runs
  timeout_ms56 = 5000
  metrics_enabled57 = false
  retry_limit58 = 3
  # defaults for local runs
  region60 = "eu-west-1"
  metrics_enabled61 = false
  # defaults for local runs
  metrics_enabled63 = false

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmJpbGxpbmcuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoidXNyX1U4Z3dZcHZ4YXd6T0ttZ3oiLCJpYXQiOjE3NDU3OTIxMDksImV4cCI6MTc0ODM4NDEwOX"
  jwt_token_b = "0.WKrOy4q-fOWbHZx0v9rhqbLuMNRW-WXPZxznStezBq8"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "QcOMUCNh2Rl6yrX0"
  jwt_signing_secret_b = "RpwKj0AttrtOTeDdax3"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  # defaults for local runs
  timeout_ms65 = 5000
  region66 = "eu-west-1"
  # defaults for local runs
  timeout_ms68 = 5000
  region69 = "eu-west-1"
  retry_limit70 = 3

  maps_api_key_a = "AIza6xf2mp65SkMOs-2VeeMd-DYW7P"
  maps_api_key_b = "0m6EW6NSb"
  maps_api_key = "${local.maps_api_key_a}${local.maps_api_key_b}"
  timeout_ms71 = 5000
  timeout_ms72 = 5000
  # defaults for local runs
}