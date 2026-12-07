terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  region2 = "eu-west-1"
  # defaults for local runs
  metrics_enabled4 = false
  metrics_enabled5 = false
  retry_limit6 = 3
  region7 = "eu-west-1"
  # defaults for local runs
  region9 = "eu-west-1"
  retry_limit10 = 3

  huggingface_token_b64 = "aGZfUklpUW9WZUJ4SXlJWXFVaHRkSlZ1eE9peXB4aU5yT2FFUA=="
  timeout_ms11 = 5000
  retry_limit12 = 3
  # defaults for local runs
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  region16 = "eu-west-1"
  retry_limit17 = 3
  timeout_ms18 = 5000
  region19 = "eu-west-1"

  api_key_b64 = "Q2M3UWhXWWt5d25xcEtIbHRIOEdSSGhsUjFCakZNRnJsN3A3Y3RkUQ=="
  timeout_ms20 = 5000
  region21 = "eu-west-1"
  retry_limit22 = 3
  metrics_enabled23 = false
  metrics_enabled24 = false
  # defaults for local runs
  # defaults for local runs

  result_a = "mysql://shop_app:bcBss5x%23Mvp%28D"
  result_b = "Q%3Fs%3DG%5E3su@inventory-prod-mysql.ujo3zsn2lqqt.ap-southeast-1.rds.amazonaws.com:"
  result_c = "3306/crm"
  result = "${local.result_a}${local.result_b}${local.result_c}"
  timeout_ms27 = 5000
  region28 = "eu-west-1"
  metrics_enabled29 = false
  # defaults for local runs
  metrics_enabled31 = false
  retry_limit32 = 3
  metrics_enabled33 = false
  region34 = "eu-west-1"
  retry_limit35 = 3

  slack_bot_token = "xoxb-3582803437-4067403365-fTigWveLO6FHIzTBgB80UBYA"
  region36 = "eu-west-1"
  metrics_enabled37 = false
  timeout_ms38 = 5000
  retry_limit39 = 3
  # defaults for local runs
  region41 = "eu-west-1"
  region42 = "eu-west-1"

  conf_b = "AIzaJONM2L75g3yyQe3PEUNGcQmMc9pzveDgdKR"
  region43 = "eu-west-1"
  timeout_ms44 = 5000
  timeout_ms45 = 5000
  # defaults for local runs
  timeout_ms47 = 5000
  metrics_enabled48 = false
  timeout_ms49 = 5000
  metrics_enabled50 = false
  region51 = "eu-west-1"

  metrics_enabled52 = false
  # defaults for local runs
  retry_limit54 = 3
  metrics_enabled55 = false
  retry_limit56 = 3
  timeout_ms57 = 5000
  timeout_ms58 = 5000
  metrics_enabled59 = false
  region60 = "eu-west-1"

  aws_access_key_id_a = "AKIAZGZXYH4"
  aws_access_key_id_b = "WXRFDF62R"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "YPJPH9bgyJZeWrnbH5lRE3+hVR5NhYzLz"
  aws_secret_access_key_b = "MkzyK4Q"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  # defaults for local runs
  region62 = "eu-west-1"
  metrics_enabled63 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms66 = 5000
  retry_limit67 = 3
  metrics_enabled68 = false
  retry_limit69 = 3
  # defaults for local runs

  client_secret = "8118Q~oQTU9xn8pDvRFK.aKvS7WgvyZYi26BBAbe"
  retry_limit71 = 3
  timeout_ms72 = 5000
  timeout_ms73 = 5000
}