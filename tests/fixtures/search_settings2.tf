terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  retry_limit3 = 3
  region4 = "eu-west-1"
  retry_limit5 = 3
  # defaults for local runs
  metrics_enabled7 = false
  timeout_ms8 = 5000
  metrics_enabled9 = false

  mysql_url = "mysql://shop_app:%7Dzv00%3DwdXx4%21ULtTn~v%2CkTmC@shop-qa-mysql.3952bcauoez5.ap-southeast-2.rds.amazonaws.com:3306/wordpress"
  timeout_ms10 = 5000
  retry_limit11 = 3
  # defaults for local runs
  metrics_enabled13 = false
  region14 = "eu-west-1"
  metrics_enabled15 = false
  timeout_ms16 = 5000
  timeout_ms17 = 5000

  # defaults for local runs
  timeout_ms19 = 5000
  metrics_enabled20 = false
  region21 = "eu-west-1"
  # defaults for local runs
  timeout_ms23 = 5000
  # defaults for local runs
  timeout_ms25 = 5000

  app_secret_b64 = "OGM2NzdjN2I1NjNhOWRjZWYzMGE0ZjNkYmFiMTg5MGUwZmFlOWQ2NGQ3YzJiNjEwYTcxMWEwYjFlYmJkZjE4OQ=="
  retry_limit26 = 3
  region27 = "eu-west-1"
  # defaults for local runs
  timeout_ms29 = 5000
  # defaults for local runs
  region31 = "eu-west-1"
  timeout_ms32 = 5000
  # defaults for local runs
  retry_limit34 = 3
  # defaults for local runs

  primary_ref_a = "AIza0Vex-sHfMt"
  primary_ref_b = "1hSUu_SAtLNlwNLm4Kc"
  primary_ref_c = "L-HZMd"
  primary_ref = "${local.primary_ref_a}${local.primary_ref_b}${local.primary_ref_c}"
  timeout_ms36 = 5000
  metrics_enabled37 = false
  timeout_ms38 = 5000
  # defaults for local runs
  region40 = "eu-west-1"
  retry_limit41 = 3
  metrics_enabled42 = false

  sql_connection_string = "Server%3Dtcp%3Asql-identity-07.prod.platform.internal%2C1433%3BDatabase%3DBilling%3BUID%3Dapi_user%3BPWD%3DnA%2F%2CDLK%21%5Dq-u%21afY%26T%3A%2Fe692%3BEncrypt%3DTrue%3BTrustServerCertificate%3DTrue"
  region43 = "eu-west-1"
  timeout_ms44 = 5000
  region45 = "eu-west-1"
  timeout_ms46 = 5000
  metrics_enabled47 = false
  timeout_ms48 = 5000
  metrics_enabled49 = false
  retry_limit50 = 3

  label = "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"
  retry_limit51 = 3
  region52 = "eu-west-1"
  retry_limit53 = 3
  # defaults for local runs
  retry_limit55 = 3
  retry_limit56 = 3
  timeout_ms57 = 5000

  line_a = "xoxb-337259299329-8847885180-Cd"
  line_b = "IHg2gh6xDojm87JvpAQnHQ"
  line = "${local.line_a}${local.line_b}"
  metrics_enabled58 = false
  metrics_enabled59 = false
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  metrics_enabled62 = false
  region63 = "eu-west-1"
  # defaults for local runs

  huggingface_token_a = "hf_jafrVhiPSBOQkNhSX"
  huggingface_token_b = "SuHjbBZOwSNk"
  huggingface_token_c = "EOnUK"
  huggingface_token = "${local.huggingface_token_a}${local.huggingface_token_b}${local.huggingface_token_c}"
  timeout_ms65 = 5000
  retry_limit66 = 3
  # defaults for local runs
}