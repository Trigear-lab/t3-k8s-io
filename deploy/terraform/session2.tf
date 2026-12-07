terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  retry_limit3 = 3
  # defaults for local runs
  metrics_enabled5 = false
  # defaults for local runs
  retry_limit7 = 3

  aws_access_key_id = "AKIA7TTI2ICWUJ4A2UZD"
  aws_secret_access_key = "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"
  region8 = "eu-west-1"
  timeout_ms9 = 5000
  retry_limit10 = 3
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  region13 = "eu-west-1"
  retry_limit14 = 3
  # defaults for local runs
  retry_limit16 = 3
  region17 = "eu-west-1"

  content_1 = "AKIABS2RKWPN25EV6U3R"
  content_2 = "lc2AJqeFyNKT6546f+wzeAWMwjPGyu3M8bD1Fxq9"
  region18 = "eu-west-1"
  region19 = "eu-west-1"
  # defaults for local runs
  timeout_ms21 = 5000
  metrics_enabled22 = false
  # defaults for local runs
  metrics_enabled24 = false

  mongodb_url = "${var.SVC_DB_URI_RO}"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled27 = false
  timeout_ms28 = 5000
  retry_limit29 = 3
  metrics_enabled30 = false
  region31 = "eu-west-1"
  retry_limit32 = 3

  setting_b64 = "Z2hzX0ZrRUw0TUZwV2RtUldMd2hCUXdGclRkZ0V5YnpSMzFjalYwRg=="
  timeout_ms33 = 5000
  retry_limit34 = 3
  region35 = "eu-west-1"
  # defaults for local runs
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  timeout_ms40 = 5000
  timeout_ms41 = 5000
  # defaults for local runs

  default_value = "512edec3d55731e38d1895dada7d34662c2d275a66ab0ab5234f219934cd7b52"
  metrics_enabled43 = false
  retry_limit44 = 3
  timeout_ms45 = 5000
  region46 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit49 = 3

  gcp_api_key = "AIzaEXAMPLEssQuKYsFIawHSAMPLEKEY0123456"
  timeout_ms50 = 5000
  timeout_ms51 = 5000
  retry_limit52 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled56 = false
  metrics_enabled57 = false
  timeout_ms58 = 5000

  line = "postgresql://analytics_ro:x%7DK2%3B%2BmA%7CJivD.TgJU%25DULwN%7B%7C@pg-ledger-05.staging.data.internal:5432/billing"
  metrics_enabled59 = false
  timeout_ms60 = 5000
  retry_limit61 = 3
  timeout_ms62 = 5000
  metrics_enabled63 = false
  metrics_enabled64 = false
  retry_limit65 = 3
  timeout_ms66 = 5000

  slack_user_token_a = "xoxp-2330101563-8342588279-5213353409062-72a29ad7da04bf620"
  slack_user_token_b = "6ba517f245c7f8d"
  slack_user_token = "${local.slack_user_token_a}${local.slack_user_token_b}"
  region67 = "eu-west-1"
  timeout_ms68 = 5000
  timeout_ms69 = 5000
}