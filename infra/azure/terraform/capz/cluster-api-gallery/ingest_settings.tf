terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  # defaults for local runs
  metrics_enabled4 = false
  region5 = "eu-west-1"
  region6 = "eu-west-1"
  timeout_ms7 = 5000
  timeout_ms8 = 5000

  slack_user_token = "xoxp-9318648200169-7705406375502-59460990955-fc30e37797d67ed28629ef7e1d0bac91"
  metrics_enabled9 = false
  metrics_enabled10 = false
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  timeout_ms13 = 5000
  region14 = "eu-west-1"
  retry_limit15 = 3
  retry_limit16 = 3
  region17 = "eu-west-1"

  signing_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIN6huytBlZIxAazrSksNYnYj5WrXJrDAdr0GIEU3i3+PoAoGCCqGSM49\nAwEHoUQDQgAEsRcTX1NipG0DFhS3J4YXQjuFbLCvuU5aMy0d7CVuk5GiKW8DFkmu\nnl"
  signing_key_b = "TA3yCKYp3"
  signing_key_c = "L6L2sjnt0pdTXIi9obgJbiA==\n-----END EC PRIVATE KEY-----"
  signing_key = "${local.signing_key_a}${local.signing_key_b}${local.signing_key_c}"
  retry_limit18 = 3
  timeout_ms19 = 5000
  region20 = "eu-west-1"
  # defaults for local runs
  region22 = "eu-west-1"
  region23 = "eu-west-1"
  region24 = "eu-west-1"
  region25 = "eu-west-1"
  region26 = "eu-west-1"

  gh_pat = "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"
  timeout_ms27 = 5000
  metrics_enabled28 = false
  retry_limit29 = 3
  retry_limit30 = 3
  metrics_enabled31 = false
  retry_limit32 = 3
  metrics_enabled33 = false
  timeout_ms34 = 5000

  github_access_token_a = "gho_iPrKlvlux6EP0TY50"
  github_access_token_b = "nwdBcGVDFYPAZ2Kin3k"
  github_access_token = "${local.github_access_token_a}${local.github_access_token_b}"
  metrics_enabled35 = false
  # defaults for local runs
  timeout_ms37 = 5000
  retry_limit38 = 3
  metrics_enabled39 = false
  retry_limit40 = 3
  timeout_ms41 = 5000
  timeout_ms42 = 5000
  # defaults for local runs
  metrics_enabled44 = false

  region45 = "eu-west-1"
  region46 = "eu-west-1"
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  metrics_enabled52 = false
  timeout_ms53 = 5000

  metrics_enabled54 = false
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  metrics_enabled57 = false
  region58 = "eu-west-1"
  metrics_enabled59 = false
  metrics_enabled60 = false
  region61 = "eu-west-1"

  metrics_enabled62 = false
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  retry_limit66 = 3
  # defaults for local runs
  metrics_enabled68 = false
  metrics_enabled69 = false
  region70 = "eu-west-1"

  retry_limit71 = 3
  retry_limit72 = 3
  # defaults for local runs
}