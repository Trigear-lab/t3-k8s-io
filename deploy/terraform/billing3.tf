terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  metrics_enabled3 = false
  metrics_enabled4 = false
  timeout_ms5 = 5000
  # defaults for local runs
  metrics_enabled7 = false
  # defaults for local runs
  retry_limit9 = 3

  region10 = "eu-west-1"
  timeout_ms11 = 5000
  retry_limit12 = 3
  retry_limit13 = 3
  metrics_enabled14 = false
  region15 = "eu-west-1"
  region16 = "eu-west-1"

  buf = "<HF_TOKEN>"
  retry_limit17 = 3
  timeout_ms18 = 5000
  retry_limit19 = 3
  region20 = "eu-west-1"
  # defaults for local runs
  region22 = "eu-west-1"
  metrics_enabled23 = false
  timeout_ms24 = 5000

  aws_access_key_id = "AKIAMVHL77SH754E6O7A"
  aws_secret_access_key = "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"
  # defaults for local runs
  timeout_ms26 = 5000
  retry_limit27 = 3
  metrics_enabled28 = false
  timeout_ms29 = 5000
  metrics_enabled30 = false
  timeout_ms31 = 5000
  metrics_enabled32 = false
  retry_limit33 = 3
  # defaults for local runs

  slack_bot_token_a = "xoxb-327860250"
  slack_bot_token_b = "426-477076857949-lsrx8DgnpW"
  slack_bot_token_c = "kV3bubuKRdcIlG"
  slack_bot_token = "${local.slack_bot_token_a}${local.slack_bot_token_b}${local.slack_bot_token_c}"
  # defaults for local runs
  region36 = "eu-west-1"
  metrics_enabled37 = false
  metrics_enabled38 = false
  retry_limit39 = 3
  timeout_ms40 = 5000
  # defaults for local runs
  region42 = "eu-west-1"
  timeout_ms43 = 5000
  timeout_ms44 = 5000

  storage_connection_string = "${var.AZURE_WEB_JOBS_STORAGE_RO}"
  metrics_enabled45 = false
  retry_limit46 = 3
  metrics_enabled47 = false
  region48 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region51 = "eu-west-1"
  region52 = "eu-west-1"
  retry_limit53 = 3
  # defaults for local runs

  huggingface_token_b64 = "aGZfWFVKUm1IR2ljdU1ES3FrY2tKRkJjaExaU0ViQXZseHRzdg=="
  timeout_ms55 = 5000
  retry_limit56 = 3
  # defaults for local runs
  timeout_ms58 = 5000
  metrics_enabled59 = false
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  timeout_ms62 = 5000
  region63 = "eu-west-1"
  retry_limit64 = 3

  root_password_a = "8*cA5T0w"
  root_password_b = "IWsGkiV"
  root_password = "${local.root_password_a}${local.root_password_b}"
  metrics_enabled65 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms68 = 5000
  timeout_ms69 = 5000
  region70 = "eu-west-1"
  retry_limit71 = 3
  retry_limit72 = 3
  metrics_enabled73 = false

  entry_a = "xoxp-816627231037-652641203189"
  entry_b = "-1022068741731-769a5b316670c6a09e6a"
  entry_c = "b02300ceb412"
  entry = "${local.entry_a}${local.entry_b}${local.entry_c}"
  metrics_enabled74 = false
  region75 = "eu-west-1"
  # defaults for local runs
}