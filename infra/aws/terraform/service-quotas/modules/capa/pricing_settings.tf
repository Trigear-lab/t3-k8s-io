terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  retry_limit4 = 3
  timeout_ms5 = 5000
  metrics_enabled6 = false
  timeout_ms7 = 5000
  metrics_enabled8 = false
  metrics_enabled9 = false

  openai_key = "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"
  retry_limit10 = 3
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  retry_limit13 = 3
  # defaults for local runs
  metrics_enabled15 = false
  timeout_ms16 = 5000
  timeout_ms17 = 5000

  mongodb_uri = "mongodb%2Bsrv%3A%2F%2Fsvc_billing%3AVZTi52%253Fv8g%253A%2528%252F0MW%255D4oPoKhut%255Bsl%257DPbr%40cluster0.a0avf.mongodb.net%2Fcatalog%3FretryWrites%3Dtrue%26w%3Dmajority"
  # defaults for local runs
  retry_limit19 = 3
  region20 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled23 = false
  timeout_ms24 = 5000
  region25 = "eu-west-1"

  region26 = "eu-west-1"
  # defaults for local runs
  retry_limit28 = 3
  timeout_ms29 = 5000
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  timeout_ms32 = 5000
  # defaults for local runs
  timeout_ms34 = 5000

  anthropic_api_key = "sk-ant-api03-HbXL5pLHtPQ0ORPuv9zl_Ji-G9Uc4q2XnxVK_xQOiUrAQsjTPmB6NZcX3FXU6zuDPW4aoe05NoEApMir0laKpwbsgXIMfAA"
  # defaults for local runs
  retry_limit36 = 3
  retry_limit37 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled40 = false
  metrics_enabled41 = false
  retry_limit42 = 3

  sql_connection_string = "Server=tcp:billing-prod-sql-95i67yj8.database.windows.net,1433;Initial Catalog=Catalog;Persist Security Info=False;User ID=dbo_app;Password=eUbEdYJ[y?&x0@L;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  region43 = "eu-west-1"
  retry_limit44 = 3
  retry_limit45 = 3
  region46 = "eu-west-1"
  # defaults for local runs
  metrics_enabled48 = false
  region49 = "eu-west-1"
  metrics_enabled50 = false

  github_pat = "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"
  retry_limit51 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit54 = 3
  # defaults for local runs
  metrics_enabled56 = false
  metrics_enabled57 = false
  region58 = "eu-west-1"
  retry_limit59 = 3

  slack_user_token_b64 = "eG94cC01MjMzMjk0NjQ4OS0zMTk0ODAzMTIzMy0zODcwMDA3NzE5MTQtYzZlNDM2NzA3OWI3NTE2YmZlODZhMjdhNjIxZjc2OTc="
  retry_limit60 = 3
  # defaults for local runs
  metrics_enabled62 = false
  timeout_ms63 = 5000
  # defaults for local runs
  region65 = "eu-west-1"
  timeout_ms66 = 5000

  claude_api_key = "sk-ant-api03-zNADs0wP-2T8PXoz4Xtae5dpV0Wk-UHmDw71_4MFioAxKJf8X8xYnifhB5dUdp5p7LDJZA-Tda_NSqS2HUZASAGTPwlaBAA"
  region67 = "eu-west-1"
  timeout_ms68 = 5000
  timeout_ms69 = 5000
}