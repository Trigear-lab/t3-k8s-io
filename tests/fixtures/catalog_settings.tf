terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  timeout_ms3 = 5000
  # defaults for local runs
  region5 = "eu-west-1"
  retry_limit6 = 3
  # defaults for local runs

  payload_b64 = "c3Y9MjAyNS0xMS0wNSZzcz1iJnNydD1jJnNwPXJsJnNlPTIwMjYtMDgtMjNUMDE6NTA6NThaJnN0PTIwMjYtMDgtMjJUMTc6NTA6MTNaJnNwcj1odHRwcyZzaWc9aGdlVXIwS1Z3VWVsandrZ2pNbHZDQTB6V000SU5GaWJhMnpzblQwcUg5MCUzRA=="
  timeout_ms8 = 5000
  metrics_enabled9 = false
  # defaults for local runs
  region11 = "eu-west-1"
  metrics_enabled12 = false
  region13 = "eu-west-1"
  region14 = "eu-west-1"
  retry_limit15 = 3

  metrics_enabled16 = false
  retry_limit17 = 3
  timeout_ms18 = 5000
  timeout_ms19 = 5000
  metrics_enabled20 = false
  timeout_ms21 = 5000
  retry_limit22 = 3

  region23 = "eu-west-1"
  region24 = "eu-west-1"
  retry_limit25 = 3
  timeout_ms26 = 5000
  metrics_enabled27 = false
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  metrics_enabled30 = false
  retry_limit31 = 3
  timeout_ms32 = 5000

  storage_account_key_a = "GpW8rO5D0Xj+bkG1/XxN+2oBrZBA3FlpS83+jAoqrcHHNwmymxtWoBXVoGom"
  storage_account_key_b = "E0XFeWBiW8nfIInn/6duH"
  storage_account_key_c = "DC9fg=="
  storage_account_key = "${local.storage_account_key_a}${local.storage_account_key_b}${local.storage_account_key_c}"
  # defaults for local runs
  retry_limit34 = 3
  region35 = "eu-west-1"
  # defaults for local runs
  timeout_ms37 = 5000
  retry_limit38 = 3
  timeout_ms39 = 5000
  # defaults for local runs
  region41 = "eu-west-1"
  # defaults for local runs

  github_access_token_a = "gho_4l2HCCv9PtRQwBqesnR"
  github_access_token_b = "iujHZ4"
  github_access_token_c = "rWRjR0olUdH"
  github_access_token = "${local.github_access_token_a}${local.github_access_token_b}${local.github_access_token_c}"
  timeout_ms43 = 5000
  retry_limit44 = 3
  region45 = "eu-west-1"
  region46 = "eu-west-1"
  timeout_ms47 = 5000
  timeout_ms48 = 5000
  retry_limit49 = 3

  meta_b64 = "Z2hvX2pyRERrMjZtbENweEZzNFhpamxrYm10UHQxV3NQRjM4QlBQYw=="
  timeout_ms50 = 5000
  metrics_enabled51 = false
  retry_limit52 = 3
  # defaults for local runs
  metrics_enabled54 = false
  retry_limit55 = 3
  timeout_ms56 = 5000
  region57 = "eu-west-1"

  mysql_dsn_a = "mysql://payments_svc:_K%2AL"
  mysql_dsn_b = "w2f%7C%3AD%214%3FtAY%5E%2B%26@events-prod-mysql.rl21z13dyq"
  mysql_dsn_c = "j4.eu-west-2.rds.amazonaws.com:3306/shop?ssl-mode=REQUIRED"
  mysql_dsn = "${local.mysql_dsn_a}${local.mysql_dsn_b}${local.mysql_dsn_c}"
  metrics_enabled58 = false
  timeout_ms59 = 5000
  # defaults for local runs
  region61 = "eu-west-1"
  timeout_ms62 = 5000
  metrics_enabled63 = false
  # defaults for local runs

  db_password = "LunarWalnut2016?"
  # defaults for local runs
  retry_limit66 = 3
  metrics_enabled67 = false
}