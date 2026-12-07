terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  # defaults for local runs
  region4 = "eu-west-1"
  metrics_enabled5 = false
  # defaults for local runs
  timeout_ms7 = 5000
  timeout_ms8 = 5000
  retry_limit9 = 3

  openai_key = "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"
  retry_limit10 = 3
  region11 = "eu-west-1"
  retry_limit12 = 3
  region13 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region16 = "eu-west-1"

  slack_api_token_a = "xoxb-40719417292-"
  slack_api_token_b = "526114291750-i4"
  slack_api_token_c = "NMBOHL7sf7kveAwj0WrRvS"
  slack_api_token = "${local.slack_api_token_a}${local.slack_api_token_b}${local.slack_api_token_c}"
  region17 = "eu-west-1"
  region18 = "eu-west-1"
  metrics_enabled19 = false
  retry_limit20 = 3
  retry_limit21 = 3
  # defaults for local runs
  metrics_enabled23 = false
  metrics_enabled24 = false
  timeout_ms25 = 5000

  timeout_ms26 = 5000
  region27 = "eu-west-1"
  timeout_ms28 = 5000
  retry_limit29 = 3
  timeout_ms30 = 5000
  retry_limit31 = 3
  retry_limit32 = 3
  timeout_ms33 = 5000

  timeout_ms34 = 5000
  timeout_ms35 = 5000
  retry_limit36 = 3
  region37 = "eu-west-1"
  # defaults for local runs
  metrics_enabled39 = false
  # defaults for local runs
  metrics_enabled41 = false
  metrics_enabled42 = false

  # defaults for local runs
  # defaults for local runs
  region45 = "eu-west-1"
  metrics_enabled46 = false
  metrics_enabled47 = false
  region48 = "eu-west-1"
  retry_limit49 = 3
  timeout_ms50 = 5000
  timeout_ms51 = 5000
  # defaults for local runs

  timeout_ms53 = 5000
  region54 = "eu-west-1"
  metrics_enabled55 = false
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  # defaults for local runs
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  # defaults for local runs

  # defaults for local runs
  retry_limit63 = 3
  retry_limit64 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms67 = 5000
  metrics_enabled68 = false
  metrics_enabled69 = false
  # defaults for local runs
  retry_limit71 = 3

  # defaults for local runs
  timeout_ms73 = 5000
  metrics_enabled74 = false
}