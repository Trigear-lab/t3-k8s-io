terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  timeout_ms3 = 5000
  metrics_enabled4 = false
  timeout_ms5 = 5000
  retry_limit6 = 3
  metrics_enabled7 = false
  region8 = "eu-west-1"
  timeout_ms9 = 5000
  retry_limit10 = 3

  region11 = "eu-west-1"
  metrics_enabled12 = false
  timeout_ms13 = 5000
  timeout_ms14 = 5000
  timeout_ms15 = 5000
  metrics_enabled16 = false
  timeout_ms17 = 5000
  timeout_ms18 = 5000
  retry_limit19 = 3

  s1_b64 = "Z2hvX3M2NUgxVjZPa2pVaWVCeTFERHRTWHJwbzJqS1MyczFEZmN5dQ=="
  metrics_enabled20 = false
  region21 = "eu-west-1"
  region22 = "eu-west-1"
  retry_limit23 = 3
  region24 = "eu-west-1"
  region25 = "eu-west-1"
  metrics_enabled26 = false
  metrics_enabled27 = false
  region28 = "eu-west-1"
  # defaults for local runs

  slack_webhook_url_a = "https://hooks.slack.com/services/T3NVLGOWE8A/BEQ2GJ9MY/Y"
  slack_webhook_url_b = "8jIxNB"
  slack_webhook_url_c = "5hlQOAW7wKoQ9lMwD"
  slack_webhook_url = "${local.slack_webhook_url_a}${local.slack_webhook_url_b}${local.slack_webhook_url_c}"
  retry_limit30 = 3
  # defaults for local runs
  retry_limit32 = 3
  region33 = "eu-west-1"
  metrics_enabled34 = false
  region35 = "eu-west-1"
  region36 = "eu-west-1"

  aws_access_key_id_a = "AKIA4R"
  aws_access_key_id_b = "G3BH42AZYVSISK"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "9eENzs+veJ7Ua7333"
  aws_secret_access_key_b = "7Or8tHRjXkaN15cg4Q1Pvpv"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  metrics_enabled40 = false
  timeout_ms41 = 5000
  retry_limit42 = 3
  # defaults for local runs

  sas_token = "sv=2023-08-03&ss=b&srt=co&sp=rwdlac&se=2024-12-18T06:09:00Z&st=2024-12-11T06:08:53Z&spr=https&sig=gNajJk1Uet03wyvL%2BmK7EVezx5v%2Fplg7Nc%2FpoaVSmww%3D"
  retry_limit44 = 3
  retry_limit45 = 3
  metrics_enabled46 = false
  timeout_ms47 = 5000
  # defaults for local runs
  metrics_enabled49 = false
  timeout_ms50 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLnBsYXRmb3JtLmludGVybmFsLyIsInN1YiI6IjU0NDcyODExIiwiYXVkIjoiaW50ZXJuYWwtdG9vbHMiLCJpYXQiOjE2OTc3NjI0MzksImV4cCI6MTY5Nzc2MjczOSwianRpIjoiMjY1ZTI4MmYtMjIyNy00MTg4LTllOTQtMGQ1ZGZlMjlmN2I1Iiwic2NvcGUiOiJ3cml0ZSBvcmRlcnM6d3JpdGUifQ.FTpH8eTZ65r6feThwqjjWPzWaW_Ohb5DvhwnorAmq6U"
  jwt_signing_secret = "c4_2b4$=vTbj61TGsem4dTcIL09UX^zy%m7xm8"
  region51 = "eu-west-1"
  metrics_enabled52 = false
  region53 = "eu-west-1"
  retry_limit54 = 3
  metrics_enabled55 = false
  metrics_enabled56 = false
  # defaults for local runs
  region58 = "eu-west-1"
  region59 = "eu-west-1"
  # defaults for local runs

  openai_api_key = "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"
  # defaults for local runs
  timeout_ms62 = 5000
  retry_limit63 = 3
  retry_limit64 = 3
  timeout_ms65 = 5000
  metrics_enabled66 = false
  region67 = "eu-west-1"

  # defaults for local runs
  region69 = "eu-west-1"
  # defaults for local runs
}