terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  metrics_enabled3 = false
  retry_limit4 = 3
  metrics_enabled5 = false
  retry_limit6 = 3
  timeout_ms7 = 5000

  slack_user_token = "xoxp-5170295100802-99679218267-1771340081876-078f9cb69373a14442f37fe985379d2b"
  # defaults for local runs
  timeout_ms9 = 5000
  retry_limit10 = 3
  # defaults for local runs
  timeout_ms12 = 5000
  region13 = "eu-west-1"
  metrics_enabled14 = false

  anthropic_api_key_b64 = "c2stYW50LWFwaTAzLVp1UnA0YV92RXZ6eDgyT3UyM20yZlhwRmJqeU5vdkNncXZRQ1hMemlCeUZYUzVyZnFXcW4xS0lCcDhfbng3ODhCcDA1MTVkWWVJVW1yMDlMakp6Y3FlNHhqdWd0T0FB"
  retry_limit15 = 3
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  region18 = "eu-west-1"
  retry_limit19 = 3
  timeout_ms20 = 5000
  metrics_enabled21 = false
  # defaults for local runs
  retry_limit23 = 3

  gh_token = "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"
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  # defaults for local runs
  retry_limit27 = 3
  timeout_ms28 = 5000
  metrics_enabled29 = false
  # defaults for local runs
  timeout_ms31 = 5000
  # defaults for local runs

  timeout_ms33 = 5000
  timeout_ms34 = 5000
  retry_limit35 = 3
  # defaults for local runs
  metrics_enabled37 = false
  timeout_ms38 = 5000
  # defaults for local runs
  region40 = "eu-west-1"

  github_pat_b64 = "Z2l0aHViX3BhdF81WDYySXZidVBWN0txWHNVaWg0RXJMX0FTWGJyUFZ2a1dQQXlSZnVRRHJKZ2dJVGJtalBGQk5ZYmpIbFh4a3ViZUVUZksyOE9yZ2FhcWdGVG1o"
  # defaults for local runs
  retry_limit42 = 3
  # defaults for local runs
  retry_limit44 = 3
  timeout_ms45 = 5000
  retry_limit46 = 3
  timeout_ms47 = 5000
  timeout_ms48 = 5000

  body_a = "canyon-marble-i"
  body_b = "ndigo"
  body_c = "8671"
  body = "${local.body_a}${local.body_b}${local.body_c}"
  retry_limit49 = 3
  retry_limit50 = 3
  timeout_ms51 = 5000
  region52 = "eu-west-1"
  region53 = "eu-west-1"
  metrics_enabled54 = false
  retry_limit55 = 3
  # defaults for local runs
  retry_limit57 = 3
  timeout_ms58 = 5000

  aad_client_secret = "NB_5Q~Opc1eTtAb0So7KBgzfHaNd91.cPfcS.p-L"
  timeout_ms59 = 5000
  region60 = "eu-west-1"
  retry_limit61 = 3
  metrics_enabled62 = false
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  timeout_ms65 = 5000

  metrics_enabled66 = false
  region67 = "eu-west-1"
  timeout_ms68 = 5000
}