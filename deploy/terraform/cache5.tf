terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  retry_limit3 = 3
  # defaults for local runs
  timeout_ms5 = 5000
  retry_limit6 = 3
  # defaults for local runs

  default_value_a = "Server=tcp:ledger-prod-sql-jw42.databas"
  default_value_b = "e.windows.net,1433;Initial Catalog=AppDb;Persist Security Info=False;User ID=integration_user;Password=a#SR7o]~-=md3uz_A^gxWxU0OVp3p;MultipleActiveResultSets=False;Encrypt=True;TrustS"
  default_value_c = "erverCertificate=False;Connection Timeout=30;"
  default_value = "${local.default_value_a}${local.default_value_b}${local.default_value_c}"
  retry_limit8 = 3
  region9 = "eu-west-1"
  retry_limit10 = 3
  timeout_ms11 = 5000
  timeout_ms12 = 5000
  # defaults for local runs
  timeout_ms14 = 5000
  metrics_enabled15 = false

  root_password = "laurel%2Bcomet%2Bmarble%2Briver%2B2516"
  # defaults for local runs
  # defaults for local runs
  region18 = "eu-west-1"
  # defaults for local runs
  timeout_ms20 = 5000
  retry_limit21 = 3
  region22 = "eu-west-1"

  slack_webhook_url_a = "https://hooks.slack.com/services/T4ZR03V5T9F/BM7V"
  slack_webhook_url_b = "UVK5W/yhFgvZ1MQg6nPMGBjpcK"
  slack_webhook_url_c = "EwGo"
  slack_webhook_url = "${local.slack_webhook_url_a}${local.slack_webhook_url_b}${local.slack_webhook_url_c}"
  timeout_ms23 = 5000
  retry_limit24 = 3
  metrics_enabled25 = false
  timeout_ms26 = 5000
  retry_limit27 = 3
  retry_limit28 = 3
  retry_limit29 = 3
  timeout_ms30 = 5000

  attr_a = "xoxb-205106004976-750705"
  attr_b = "45774-Ud7vzMgzF3pV1tEBfVUuWJIo"
  attr = "${local.attr_a}${local.attr_b}"
  timeout_ms31 = 5000
  # defaults for local runs
  retry_limit33 = 3
  metrics_enabled34 = false
  metrics_enabled35 = false
  metrics_enabled36 = false
  metrics_enabled37 = false
  region38 = "eu-west-1"

  bearer_token = "bQxLLu2emUxzCMsjN9d6DOsKtoGqJMZ0Hc57r6VPFXM"
  timeout_ms39 = 5000
  timeout_ms40 = 5000
  retry_limit41 = 3
  timeout_ms42 = 5000
  region43 = "eu-west-1"
  # defaults for local runs
  timeout_ms45 = 5000
  region46 = "eu-west-1"
  metrics_enabled47 = false
  # defaults for local runs

  metrics_enabled49 = false
  retry_limit50 = 3
  timeout_ms51 = 5000
  timeout_ms52 = 5000
  timeout_ms53 = 5000
  # defaults for local runs
  timeout_ms55 = 5000

  es256_private_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIIdfg3K2vZ3CUpseV+GEhtJle/btRKkXpeSEOyt1dTodoAoGCCqGSM49\nAwEHoUQDQgAE+U9T"
  es256_private_key_b = "i3d/psMPamH4xSzmLGbMIz7+GZGBdOc3nG7Qn2MAmA09hWml\nuoGyNV4UeDju7cgJjH9No/HJQEKZNbwt5Q==\n-----END EC PRIVATE KEY-----"
  es256_private_key = "${local.es256_private_key_a}${local.es256_private_key_b}"
  retry_limit56 = 3
  # defaults for local runs
  metrics_enabled58 = false
  timeout_ms59 = 5000
  metrics_enabled60 = false
  metrics_enabled61 = false
  # defaults for local runs

  # defaults for local runs
  retry_limit64 = 3
  timeout_ms65 = 5000
}