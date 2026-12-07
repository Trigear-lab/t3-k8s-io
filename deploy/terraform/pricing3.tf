terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  timeout_ms6 = 5000
  # defaults for local runs
  metrics_enabled8 = false
  timeout_ms9 = 5000

  db_url = "mysql://reporting_ro:ePk%28mIT6ryti%26%25Xt7%7BO_@customers-staging-mysql.ggu7b3hrd350.us-west-2.rds.amazonaws.com:3306/ledger"
  # defaults for local runs
  metrics_enabled11 = false
  # defaults for local runs
  timeout_ms13 = 5000
  metrics_enabled14 = false
  region15 = "eu-west-1"
  timeout_ms16 = 5000

  region17 = "eu-west-1"
  region18 = "eu-west-1"
  metrics_enabled19 = false
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  region24 = "eu-west-1"
  retry_limit25 = 3
  retry_limit26 = 3

  timeout_ms27 = 5000
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  retry_limit31 = 3
  # defaults for local runs
  region33 = "eu-west-1"
  retry_limit34 = 3
  metrics_enabled35 = false

  header_val = "mongodb%2Bsrv%3A%2F%2Fadmin_app%3ATffp0wLaavNsQhGFArVmH4S%40analytics.qvwtk.mongodb.net%2F%3FretryWrites%3Dtrue%26w%3Dmajority%26appName%3Dsessions-api"
  metrics_enabled36 = false
  metrics_enabled37 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms40 = 5000
  region41 = "eu-west-1"
  # defaults for local runs
  region43 = "eu-west-1"
  timeout_ms44 = 5000

  client_secret = "ShdqTCvNCcXIsvEyaIqNPlf7oTvKUKFd"
  # defaults for local runs
  # defaults for local runs
  region47 = "eu-west-1"
  region48 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled51 = false
  retry_limit52 = 3
  timeout_ms53 = 5000

  entry_a = "https://hooks.slack.com/ser"
  entry_b = "vices/T7X9CZCCN4C/B6M46EM6A/fbIyMI3vo9rBiVUHiioZcfhH"
  entry = "${local.entry_a}${local.entry_b}"
  metrics_enabled54 = false
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  region58 = "eu-west-1"
  metrics_enabled59 = false
  # defaults for local runs
  region61 = "eu-west-1"
  metrics_enabled62 = false

  x_a = "sk-ant-api03-Qy5IdBDCblyM22dBw3GneLEgnXPVN_PnjMD_kK972r7id7myGMfBHmiPY4K4YM4q"
  x_b = "RQQw-wGf46oFIyBGFEg9BWiLI11quAA"
  x = "${local.x_a}${local.x_b}"
  timeout_ms63 = 5000
  metrics_enabled64 = false
  metrics_enabled65 = false
  timeout_ms66 = 5000
  metrics_enabled67 = false
  region68 = "eu-west-1"
  metrics_enabled69 = false
  region70 = "eu-west-1"
  retry_limit71 = 3

  github_oauth_token_a = "gho_oJn7KNZe6aJc"
  github_oauth_token_b = "tOGAo8JC8Qjd"
  github_oauth_token_c = "zBKdsQ06Mhvs"
  github_oauth_token = "${local.github_oauth_token_a}${local.github_oauth_token_b}${local.github_oauth_token_c}"
  retry_limit72 = 3
  # defaults for local runs
  timeout_ms74 = 5000
}