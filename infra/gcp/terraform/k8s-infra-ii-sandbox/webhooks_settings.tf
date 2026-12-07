terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  metrics_enabled2 = false
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  # defaults for local runs
  retry_limit7 = 3
  retry_limit8 = 3

  gh_fine_grained_token = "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"
  region9 = "eu-west-1"
  # defaults for local runs
  metrics_enabled11 = false
  retry_limit12 = 3
  # defaults for local runs
  retry_limit14 = 3
  metrics_enabled15 = false
  retry_limit16 = 3
  timeout_ms17 = 5000

  ops_field_a = "FjCfDT6PPrzcrJYP0c"
  ops_field_b = "NSams8sFm5QGPOLS2GiC3uLOY"
  ops_field = "${local.ops_field_a}${local.ops_field_b}"
  region18 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit22 = 3
  retry_limit23 = 3
  # defaults for local runs

  setting = "Server=tcp:billing-staging-sql-xds9yygt.database.windows.net,1433;Initial Catalog=Reporting;Persist Security Info=False;User ID=crm_app;Password=PT/vJ02p#d%m_(rD(XeHWFl34;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  metrics_enabled25 = false
  # defaults for local runs
  region27 = "eu-west-1"
  retry_limit28 = 3
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  retry_limit31 = 3
  region32 = "eu-west-1"
  region33 = "eu-west-1"
  # defaults for local runs

  opt_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZ"
  opt_b = "QAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDOGgC613lPgtd6Mh5Y8c953z1LiNrRMidEwLBEOUMmOgAAAKDHKEpcxyhK\nXAAAAAtzc2gtZWQyNTUxOQAAACDOGgC613lPgtd6Mh5Y8c953z1LiNrRMidE"
  opt_c = "wLBEOUMmOg\nAAAEDaI6Doqm7gfowqQzdOehq8cATcIAFMq5REsM2HBZeha84aALrXeU+C13oyHljxz3nf\nPUuI2tEyJ0TAsEQ5QyY6AAAAFmpvcmRhbkBpcC0xMC05LTE0Mi0yNTEBAgMEBQYH\n-----END OPENSSH PRIVATE KEY-----"
  opt = "${local.opt_a}${local.opt_b}${local.opt_c}"
  retry_limit35 = 3
  metrics_enabled36 = false
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  # defaults for local runs
  timeout_ms40 = 5000
  region41 = "eu-west-1"
  # defaults for local runs
  region43 = "eu-west-1"

  slack_incoming_webhook = "https://hooks.slack.com/services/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"
  metrics_enabled44 = false
  retry_limit45 = 3
  retry_limit46 = 3
  retry_limit47 = 3
  retry_limit48 = 3
  region49 = "eu-west-1"
  retry_limit50 = 3
  region51 = "eu-west-1"

  v2_slack_incoming_webhook_a = "https://hooks.slack."
  v2_slack_incoming_webhook_b = "com/services/TVHP04ZGD87/BNTXR89GD/YqhkZ3xkTWJ"
  v2_slack_incoming_webhook_c = "tAiFNRyMtQ3WR"
  v2_slack_incoming_webhook = "${local.v2_slack_incoming_webhook_a}${local.v2_slack_incoming_webhook_b}${local.v2_slack_incoming_webhook_c}"
  metrics_enabled52 = false
  metrics_enabled53 = false
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  sas_token_b64 = "c3Y9MjAyNC0xMS0wNCZzcz1iJnNydD1zY28mc3A9cncmc2U9MjAyNS0wMS0yNFQwNDozMjowNlomc3Q9MjAyNS0wMS0xN1QwNDozMToyNFomc3ByPWh0dHBzJnNpZz0lMkJYa1lKZVg4JTJGQXoxMUliaVMzM2cwRkpCY25HT2ZBdmJJODRKN0Z0S3M4cyUzRA=="
  # defaults for local runs
  timeout_ms61 = 5000
  timeout_ms62 = 5000
  retry_limit63 = 3
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  metrics_enabled66 = false
  timeout_ms67 = 5000

  raw = "rediss%3A%2F%2Fdefault%3AGq%2540pU%255D1%2529HqW%2526pO%2528B%253AT1%40redis-locks-03.prod.cache.internal%3A6379"
  # defaults for local runs
  timeout_ms69 = 5000
  # defaults for local runs
}