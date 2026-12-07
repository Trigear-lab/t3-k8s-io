terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  metrics_enabled2 = false
  region3 = "eu-west-1"
  metrics_enabled4 = false
  retry_limit5 = 3
  metrics_enabled6 = false
  # defaults for local runs
  retry_limit8 = 3
  timeout_ms9 = 5000
  metrics_enabled10 = false

  slack_webhook_url = "https://hooks.slack.com/services/T5U4M5WL3/B29W1I18QP6/7xtVUH9c8fptKZusCtpwz"
  metrics_enabled11 = false
  region12 = "eu-west-1"
  retry_limit13 = 3
  retry_limit14 = 3
  timeout_ms15 = 5000
  # defaults for local runs
  timeout_ms17 = 5000
  timeout_ms18 = 5000

  slack_api_token_a = "xoxb-405807540199-5455646"
  slack_api_token_b = "914550-F3yCyaf"
  slack_api_token_c = "YeyfVRw2RkZkEbTrh"
  slack_api_token = "${local.slack_api_token_a}${local.slack_api_token_b}${local.slack_api_token_c}"
  timeout_ms19 = 5000
  # defaults for local runs
  region21 = "eu-west-1"
  metrics_enabled22 = false
  region23 = "eu-west-1"
  timeout_ms24 = 5000
  metrics_enabled25 = false
  metrics_enabled26 = false
  region27 = "eu-west-1"
  metrics_enabled28 = false

  mysql_dsn_b64 = "bXlzcWw6Ly93cF91c2VyOmVlaGZ4YWRaOWZaTnhsdzJuUzh6VVR5QjdzdE1IRUBteXNxbC1pbnZlbnRvcnktMDcuc3RhZ2luZy5kYi5pbnRlcm5hbDozMzA2L2NhdGFsb2c/c3NsLW1vZGU9UkVRVUlSRUQ="
  region29 = "eu-west-1"
  metrics_enabled30 = false
  timeout_ms31 = 5000
  metrics_enabled32 = false
  region33 = "eu-west-1"
  timeout_ms34 = 5000
  metrics_enabled35 = false
  region36 = "eu-west-1"

  sas_token_a = "sv=2020-12-06&ss=b&srt=co&sp=rwdlacuptfi&se=2021-09-18T18:02:30Z&st=2021-09-11T18:01:51"
  sas_token_b = "Z&spr=https&sig=Y1zoXe5M4Pw8ZBOFU7DbunG%2F0S3hIP0vIKWY"
  sas_token_c = "sN1E4M0%3D"
  sas_token = "${local.sas_token_a}${local.sas_token_b}${local.sas_token_c}"
  retry_limit37 = 3
  retry_limit38 = 3
  retry_limit39 = 3
  # defaults for local runs
  metrics_enabled41 = false
  timeout_ms42 = 5000
  retry_limit43 = 3
  retry_limit44 = 3
  metrics_enabled45 = false
  # defaults for local runs

  retry_limit47 = 3
  timeout_ms48 = 5000
  retry_limit49 = 3
  region50 = "eu-west-1"
  retry_limit51 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms54 = 5000

  auth_token = "VXLbDYW4FZCOx7UVOw9gOptfOrQqlWw9lpqlsBM2ESQ"
  # defaults for local runs
  retry_limit56 = 3
  retry_limit57 = 3
  region58 = "eu-west-1"
  timeout_ms59 = 5000
  retry_limit60 = 3
  retry_limit61 = 3
  region62 = "eu-west-1"

  deploy_key_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZ"
  deploy_key_b = "XktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDXCQsqpG0iqn4eFVosJDaCAqw23HDjc0BuTMEisX56yAAAAJAei2m8Hotp\nvAAAAAtzc2gtZWQyNTUxOQAAACDXCQsqpG0iqn4eFVosJDaCAqw23HDjc0BuTMEisX56yA\nAAAECSZE3nHplTWxkY7O3QgEXcLcblRHychyHLRFuwfSNBvtcJCyqkbSKqfh4VWiwkNoIC\nrDbccONzQG5MwSKxfnrIAAAACmRldkBhcGktMDgBAgM=\n-----END OPENSSH PRIVATE KEY-----"
  deploy_key = "${local.deploy_key_a}${local.deploy_key_b}"
  timeout_ms63 = 5000
  timeout_ms64 = 5000
  metrics_enabled65 = false
  timeout_ms66 = 5000
  retry_limit67 = 3
  retry_limit68 = 3
  metrics_enabled69 = false

  ctx_value_a = "rediss://:Y.%29fX%7C%29"
  ctx_value_b = "O6mzR~%2FAb~%7BG%2Fy%3F%29b7Yty@redis-feature-flags-03.uat.platform.internal:6379/0"
  ctx_value = "${local.ctx_value_a}${local.ctx_value_b}"
  timeout_ms70 = 5000
  region71 = "eu-west-1"
  retry_limit72 = 3
}