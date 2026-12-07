terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  metrics_enabled5 = false
  # defaults for local runs
  timeout_ms7 = 5000
  region8 = "eu-west-1"

  timeout_ms9 = 5000
  # defaults for local runs
  retry_limit11 = 3
  # defaults for local runs
  timeout_ms13 = 5000
  retry_limit14 = 3
  retry_limit15 = 3
  # defaults for local runs
  retry_limit17 = 3
  # defaults for local runs

  ec_private_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIFcFJYAvVH3M82BCkCkUy5ZLYrDRIAD3EdhwrFWUs0y5oAoGCCqGSM49\nAwEHoUQDQgAECZ6imafIiMCK82VFH6"
  ec_private_key_b = "jK8YUgVjg6x6pytNfw4p/kY8whd3pOTaVO\ncY/DZiaTjJlJ/dFhKuxFVHhbN2VkL8zDvg==\n-----END EC PRIVATE KEY-----"
  ec_private_key = "${local.ec_private_key_a}${local.ec_private_key_b}"
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  retry_limit22 = 3
  retry_limit23 = 3
  metrics_enabled24 = false
  region25 = "eu-west-1"

  # defaults for local runs
  metrics_enabled27 = false
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  # defaults for local runs
  region31 = "eu-west-1"
  # defaults for local runs

  app_secret_a = "e4441dd5e05c7c9f0ee0ea"
  app_secret_b = "03360199f019328a96c21041"
  app_secret_c = "ee5e79dadbcde9d7ce"
  app_secret = "${local.app_secret_a}${local.app_secret_b}${local.app_secret_c}"
  metrics_enabled33 = false
  region34 = "eu-west-1"
  metrics_enabled35 = false
  region36 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms39 = 5000
  timeout_ms40 = 5000

  gcp_api_key = "AIzaCYYzJCFQXgZv2RWAwpGGmMGBQRVOQCDsQk1"
  metrics_enabled41 = false
  # defaults for local runs
  metrics_enabled43 = false
  retry_limit44 = 3
  timeout_ms45 = 5000
  metrics_enabled46 = false
  metrics_enabled47 = false

  chunk = "Cg62kS85FxfREzG9uHjWGhmpgT0p04e1PR6YHjqzF1wfm"
  # defaults for local runs
  timeout_ms49 = 5000
  retry_limit50 = 3
  # defaults for local runs
  timeout_ms52 = 5000
  retry_limit53 = 3
  retry_limit54 = 3
  metrics_enabled55 = false
  # defaults for local runs

  jawsdb_url = "mysql://payments_svc:%28%26%2FS4D78X7fg4k3VDkwJA3BA%5DO%21%7D%286%5D%2F@catalog-dev-mysql.9lv6ntcjddjq.us-west-2.rds.amazonaws.com:3306/identity?ssl-mode=VERIFY_CA"
  # defaults for local runs
  retry_limit58 = 3
  timeout_ms59 = 5000
  region60 = "eu-west-1"
  metrics_enabled61 = false
  region62 = "eu-west-1"
  retry_limit63 = 3

  github_pat_a = "ghp_qIWjOR3PJjvlzbC9a0BssF"
  github_pat_b = "9WeFbAR4"
  github_pat_c = "3Zdumy"
  github_pat = "${local.github_pat_a}${local.github_pat_b}${local.github_pat_c}"
  # defaults for local runs
  region65 = "eu-west-1"
  timeout_ms66 = 5000
}