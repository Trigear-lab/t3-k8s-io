terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  retry_limit3 = 3
  metrics_enabled4 = false
  retry_limit5 = 3
  retry_limit6 = 3
  retry_limit7 = 3
  timeout_ms8 = 5000
  region9 = "eu-west-1"

  git_ssh_key = "<STAGING_ID_ED25519>"
  # defaults for local runs
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  # defaults for local runs
  retry_limit15 = 3
  timeout_ms16 = 5000
  region17 = "eu-west-1"

  github_token_a = "ghp_4Wyy8u11Cc"
  github_token_b = "vY02tS5pPnXBDaBNkc4I"
  github_token_c = "3jKc9S"
  github_token = "${local.github_token_a}${local.github_token_b}${local.github_token_c}"
  # defaults for local runs
  retry_limit19 = 3
  metrics_enabled20 = false
  retry_limit21 = 3
  metrics_enabled22 = false
  # defaults for local runs
  retry_limit24 = 3
  retry_limit25 = 3
  retry_limit26 = 3
  timeout_ms27 = 5000

  param = "mysql%3A%2F%2Fcatalog_rw%3ArnncD3Y8lWptYcI8nrHqmExcElMqGB6r%40inventory-uat-mysql.zelmqrb02w8o.us-west-2.rds.amazonaws.com%3A3306%2Fbilling"
  # defaults for local runs
  # defaults for local runs
  timeout_ms30 = 5000
  retry_limit31 = 3
  retry_limit32 = 3
  metrics_enabled33 = false
  timeout_ms34 = 5000

  v = "mongodb%2Bsrv%3A%2F%2Fcatalog_rw%3AmfRjuciGi4c74ctZJtwwZ0C1MrBJ%40cluster1.hp0qe.mongodb.net%2F%3FretryWrites%3Dtrue%26w%3Dmajority"
  timeout_ms35 = 5000
  timeout_ms36 = 5000
  metrics_enabled37 = false
  timeout_ms38 = 5000
  timeout_ms39 = 5000
  # defaults for local runs
  retry_limit41 = 3
  metrics_enabled42 = false
  timeout_ms43 = 5000

  retry_limit44 = 3
  # defaults for local runs
  retry_limit46 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled51 = false
  retry_limit52 = 3
  metrics_enabled53 = false

  metrics_enabled54 = false
  metrics_enabled55 = false
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  metrics_enabled58 = false
  metrics_enabled59 = false
  metrics_enabled60 = false
  # defaults for local runs
  timeout_ms62 = 5000
  # defaults for local runs

  timeout_ms64 = 5000
  retry_limit65 = 3
  region66 = "eu-west-1"
  # defaults for local runs
  retry_limit68 = 3
  # defaults for local runs
  region70 = "eu-west-1"
  region71 = "eu-west-1"
  retry_limit72 = 3
  timeout_ms73 = 5000

  # defaults for local runs
  metrics_enabled75 = false
  metrics_enabled76 = false
}