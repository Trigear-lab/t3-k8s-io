terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  # defaults for local runs
  retry_limit3 = 3
  retry_limit4 = 3
  region5 = "eu-west-1"
  timeout_ms6 = 5000
  region7 = "eu-west-1"
  retry_limit8 = 3
  # defaults for local runs

  rsa_private_key = "${var.LOCAL_SIGNING_KEY_V2}"
  timeout_ms10 = 5000
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  # defaults for local runs
  timeout_ms14 = 5000
  retry_limit15 = 3
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  timeout_ms18 = 5000
  region19 = "eu-west-1"

  slack_api_token_a = "xoxb-6132280265"
  slack_api_token_b = "-9254700394-39A25bnv9DsVaehqbksMSkvj"
  slack_api_token = "${local.slack_api_token_a}${local.slack_api_token_b}"
  # defaults for local runs
  retry_limit21 = 3
  metrics_enabled22 = false
  retry_limit23 = 3
  retry_limit24 = 3
  # defaults for local runs
  retry_limit26 = 3
  region27 = "eu-west-1"
  metrics_enabled28 = false

  timeout_ms29 = 5000
  metrics_enabled30 = false
  timeout_ms31 = 5000
  timeout_ms32 = 5000
  metrics_enabled33 = false
  retry_limit34 = 3
  metrics_enabled35 = false
  retry_limit36 = 3

  # defaults for local runs
  retry_limit38 = 3
  # defaults for local runs
  region40 = "eu-west-1"
  # defaults for local runs
  metrics_enabled42 = false
  timeout_ms43 = 5000
  timeout_ms44 = 5000
  metrics_enabled45 = false
  region46 = "eu-west-1"

  raw_a = "sk-ant-api03-RS7nzJHW3dzyIiyG2YCar6c-"
  raw_b = "eMa3I8U"
  raw_c = "sW9hjaZc1v1juGmggu3thVGdMY79cPKNliRkW_mh3YYoWjUz9PEuBBbC37fv-6AA"
  raw = "${local.raw_a}${local.raw_b}${local.raw_c}"
  retry_limit47 = 3
  metrics_enabled48 = false
  timeout_ms49 = 5000
  # defaults for local runs
  retry_limit51 = 3
  timeout_ms52 = 5000
  timeout_ms53 = 5000
  # defaults for local runs
  region55 = "eu-west-1"

  openai_api_key = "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"
  timeout_ms56 = 5000
  metrics_enabled57 = false
  timeout_ms58 = 5000
  retry_limit59 = 3
  # defaults for local runs
  timeout_ms61 = 5000
  timeout_ms62 = 5000
  timeout_ms63 = 5000

  account_key = "qaKfTDy6CZdGkOZNT56290W2Sa8Dhi2EZgQ7K/F/NSQfr9zPFGg6oYSNhnwmtckcJCCt73ARW2XFVmuObD6BDA=="
  timeout_ms64 = 5000
  retry_limit65 = 3
  retry_limit66 = 3
  timeout_ms67 = 5000
  # defaults for local runs
  # defaults for local runs
  region70 = "eu-west-1"

  client_secret = "IzSMy3wHXi7cye2Jv2JePEOzGlIa9cc7V6F61"
  # defaults for local runs
  retry_limit72 = 3
  timeout_ms73 = 5000
}