terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  metrics_enabled5 = false
  # defaults for local runs
  # defaults for local runs
  region8 = "eu-west-1"

  gh_fine_grained_token_a = "github_pat_coEcNSi2jy1T9MLzzKjdPX_Wl91g2m7Hp"
  gh_fine_grained_token_b = "FwL7gGeqoozMr9rVoLwtdBDSvuB"
  gh_fine_grained_token_c = "4spj87JpPhxDZQrqry1FHX"
  gh_fine_grained_token = "${local.gh_fine_grained_token_a}${local.gh_fine_grained_token_b}${local.gh_fine_grained_token_c}"
  timeout_ms9 = 5000
  metrics_enabled10 = false
  metrics_enabled11 = false
  metrics_enabled12 = false
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  retry_limit15 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit18 = 3

  timeout_ms19 = 5000
  timeout_ms20 = 5000
  # defaults for local runs
  retry_limit22 = 3
  region23 = "eu-west-1"
  retry_limit24 = 3
  region25 = "eu-west-1"

  attr = "postgresql://app_rw:7P~%3F%3Bh%7BUM%5EN%2F4E%5B%3D%23Wtz%40YX%3D@pg-billing-11.dev.infra.internal:5432/payments"
  timeout_ms26 = 5000
  timeout_ms27 = 5000
  metrics_enabled28 = false
  metrics_enabled29 = false
  timeout_ms30 = 5000
  timeout_ms31 = 5000
  retry_limit32 = 3
  timeout_ms33 = 5000
  region34 = "eu-west-1"

  openai_api_key = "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"
  timeout_ms35 = 5000
  region36 = "eu-west-1"
  retry_limit37 = 3
  # defaults for local runs
  metrics_enabled39 = false
  metrics_enabled40 = false
  metrics_enabled41 = false

  slack_bot_token = "xoxb-592678727436-4354323180-837r8WtQMTakWFbANADHAyEg"
  # defaults for local runs
  metrics_enabled43 = false
  timeout_ms44 = 5000
  region45 = "eu-west-1"
  region46 = "eu-west-1"
  retry_limit47 = 3
  region48 = "eu-west-1"
  region49 = "eu-west-1"
  retry_limit50 = 3
  metrics_enabled51 = false

  region52 = "eu-west-1"
  # defaults for local runs
  timeout_ms54 = 5000
  # defaults for local runs
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  region58 = "eu-west-1"
  metrics_enabled59 = false
  region60 = "eu-west-1"
  retry_limit61 = 3

  aws_access_key_id_a = "AKIAA3"
  aws_access_key_id_b = "FFBVXO57CG6ESU"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "GHzHbt2tBGwOpMCBIB20"
  aws_secret_access_key_b = "DF9ji1/07yjafboguu+t"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  metrics_enabled62 = false
  timeout_ms63 = 5000
  retry_limit64 = 3
  retry_limit65 = 3
  timeout_ms66 = 5000
  retry_limit67 = 3
  # defaults for local runs
  # defaults for local runs

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgub3JkZXJzLmludGVybmFsIiwic3ViIjoidXNyX1BCWGc5TFAzQ3liV1F"
  jwt_token_b = "2YjciLCJpYXQiOjE3MzkxMDMxNzcsImV4cCI6MTczOTEwNjc3NywianRpIjoiZmFlYjU2N"
  jwt_token_c = "DQtYTgxNS00ZTA1LWE1OGQtMmUxOThmMGRmYjU2In0.9KvYMOGUI5sUtuvCdT9gzz7xuJd9-xu3eXFhSZo49Mc"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "rx3$&&c2XMQsCE*5tx9SH~"
  jwt_signing_secret_b = "eVAb1"
  jwt_signing_secret_c = "hkFyqg@5Uvif122="
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  region70 = "eu-west-1"
  retry_limit71 = 3
  metrics_enabled72 = false
}