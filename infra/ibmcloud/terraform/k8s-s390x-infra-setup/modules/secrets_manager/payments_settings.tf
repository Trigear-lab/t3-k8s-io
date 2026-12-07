terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  retry_limit3 = 3
  metrics_enabled4 = false
  metrics_enabled5 = false
  timeout_ms6 = 5000
  metrics_enabled7 = false

  entra_client_secret = "uZ58Q~A_jr1iIoRtF1opaUL8CZGfKlEkLOZbCm6L"
  timeout_ms8 = 5000
  timeout_ms9 = 5000
  metrics_enabled10 = false
  # defaults for local runs
  retry_limit12 = 3
  metrics_enabled13 = false
  timeout_ms14 = 5000

  openai_api_key_a = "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"
  openai_api_key_b = "b68Vr712abDrvWlg"
  openai_api_key = "${local.openai_api_key_a}${local.openai_api_key_b}"
  metrics_enabled15 = false
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  region18 = "eu-west-1"
  metrics_enabled19 = false
  retry_limit20 = 3
  timeout_ms21 = 5000
  metrics_enabled22 = false
  metrics_enabled23 = false

  github_pat_a = "github_pat_lJ9TMw3kC62vNylp5UZ0f8_7DJLF23Vs8"
  github_pat_b = "vDDg3TUWngXd8RxLKvKkfYwZQsMZQTvqUTw"
  github_pat_c = "iYFJQIWhN3lX4q"
  github_pat = "${local.github_pat_a}${local.github_pat_b}${local.github_pat_c}"
  region24 = "eu-west-1"
  timeout_ms25 = 5000
  metrics_enabled26 = false
  region27 = "eu-west-1"
  # defaults for local runs
  retry_limit29 = 3
  # defaults for local runs
  retry_limit31 = 3
  metrics_enabled32 = false

  primary_openai_api_key = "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"
  region33 = "eu-west-1"
  metrics_enabled34 = false
  region35 = "eu-west-1"
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  timeout_ms38 = 5000
  # defaults for local runs

  retry_limit40 = 3
  region41 = "eu-west-1"
  # defaults for local runs
  region43 = "eu-west-1"
  region44 = "eu-west-1"
  metrics_enabled45 = false
  region46 = "eu-west-1"
  # defaults for local runs
  timeout_ms48 = 5000
  # defaults for local runs

  value = "P4l4anbfhBbh3i30jWxOZi2ukdJxc6RNbAa6saJ2nPU"
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  # defaults for local runs
  region53 = "eu-west-1"
  metrics_enabled54 = false
  retry_limit55 = 3
  timeout_ms56 = 5000

  maps_api_key_a = "AIza4bQlKlREn8X"
  maps_api_key_b = "QbE6RG"
  maps_api_key_c = "6UD0o39wRQmm8ByymR"
  maps_api_key = "${local.maps_api_key_a}${local.maps_api_key_b}${local.maps_api_key_c}"
  timeout_ms57 = 5000
  region58 = "eu-west-1"
  retry_limit59 = 3
  metrics_enabled60 = false
  region61 = "eu-west-1"
  timeout_ms62 = 5000
  metrics_enabled63 = false

  # defaults for local runs
  timeout_ms65 = 5000
  retry_limit66 = 3
}