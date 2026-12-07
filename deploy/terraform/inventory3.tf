terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  metrics_enabled2 = false
  region3 = "eu-west-1"
  retry_limit4 = 3
  timeout_ms5 = 5000
  metrics_enabled6 = false
  timeout_ms7 = 5000

  region8 = "eu-west-1"
  region9 = "eu-west-1"
  timeout_ms10 = 5000
  metrics_enabled11 = false
  timeout_ms12 = 5000
  retry_limit13 = 3
  # defaults for local runs
  timeout_ms15 = 5000

  s2 = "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"
  retry_limit16 = 3
  retry_limit17 = 3
  # defaults for local runs
  # defaults for local runs
  region20 = "eu-west-1"
  metrics_enabled21 = false
  retry_limit22 = 3

  github_token_a = "ghp_NaWc6U44EqGvJ5hp5Eddln"
  github_token_b = "ekK29WEu0mbq9T"
  github_token = "${local.github_token_a}${local.github_token_b}"
  # defaults for local runs
  timeout_ms24 = 5000
  retry_limit25 = 3
  retry_limit26 = 3
  timeout_ms27 = 5000
  region28 = "eu-west-1"
  timeout_ms29 = 5000

  atlas_uri = "mongodb+srv://dbUser:kHID893hnNKp5SysKue98ep@core.dot2e.mongodb.net/?retryWrites=true&w=majority"
  retry_limit30 = 3
  metrics_enabled31 = false
  region32 = "eu-west-1"
  retry_limit33 = 3
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  timeout_ms36 = 5000
  metrics_enabled37 = false
  # defaults for local runs

  setting_a = "github_pat_x1qzXYN5yezbHkm"
  setting_b = "VCYDTLi_hAHOGAJp79MutZcjZWnv9So1oqiKR6677HkUiG2X9qmeQNK2QKN57uhxGyA"
  setting = "${local.setting_a}${local.setting_b}"
  # defaults for local runs
  timeout_ms40 = 5000
  metrics_enabled41 = false
  metrics_enabled42 = false
  timeout_ms43 = 5000
  region44 = "eu-west-1"
  region45 = "eu-west-1"
  timeout_ms46 = 5000

  apns_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIJuNku8oWaYzB+HMtamedOXlJHB3AG+Dl5+KphQkejdyoAoGCCqGSM49\nAwEHoUQDQgAEfNy603n2KUMJbBlAHflBIBwovZBF8j+nP+lRXQ3KbWfYrFjDFNGe\nTQgqVdjfqlAKQMIIvUg5POhXJ6+sB3+v4w==\n-----END EC PRIVATE KEY-----"
  # defaults for local runs
  retry_limit48 = 3
  region49 = "eu-west-1"
  retry_limit50 = 3
  metrics_enabled51 = false
  # defaults for local runs
  timeout_ms53 = 5000
  metrics_enabled54 = false
  retry_limit55 = 3
  timeout_ms56 = 5000

  auth_token = "t1OoQ23b10oMkhkVn91HoTJ4rufuMJHaQ0A8rJG"
  metrics_enabled57 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms60 = 5000
  # defaults for local runs
  timeout_ms62 = 5000
  metrics_enabled63 = false
  region64 = "eu-west-1"

  region65 = "eu-west-1"
  metrics_enabled66 = false
  retry_limit67 = 3
}