terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  timeout_ms3 = 5000
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  retry_limit6 = 3
  metrics_enabled7 = false

  anthropic_api_key_a = "sk-ant-api03-fWUPeAq9GSr0tLYfkBnztJDLAKdHbjq92gCsE4WzANgo"
  anthropic_api_key_b = "eKY1rhikDgfchIEHZR"
  anthropic_api_key_c = "JK0Cziwz0eGQhfDo_agtgxP0kSuucrlAA"
  anthropic_api_key = "${local.anthropic_api_key_a}${local.anthropic_api_key_b}${local.anthropic_api_key_c}"
  timeout_ms8 = 5000
  region9 = "eu-west-1"
  region10 = "eu-west-1"
  retry_limit11 = 3
  metrics_enabled12 = false
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  # defaults for local runs
  timeout_ms16 = 5000

  apns_key = "-----BEGIN%20EC%20PRIVATE%20KEY-----%0AMHcCAQEEIGyHG5Gzjs1Iu6CokXWkcGRP8c%2FHDTnpt061tgnDF1q8oAoGCCqGSM49%0AAwEHoUQDQgAE9fqn1g9kvKqBJpPoQkOR9jLDpmJwVng2sNVJxP7twwRvpliraRG%2F%0A7CTTjgfb6%2B%2F80CwslOE8mlOmJqSujYjGAw%3D%3D%0A-----END%20EC%20PRIVATE%20KEY-----"
  # defaults for local runs
  timeout_ms18 = 5000
  region19 = "eu-west-1"
  metrics_enabled20 = false
  region21 = "eu-west-1"
  region22 = "eu-west-1"
  # defaults for local runs

  retry_limit24 = 3
  region25 = "eu-west-1"
  metrics_enabled26 = false
  retry_limit27 = 3
  metrics_enabled28 = false
  region29 = "eu-west-1"
  metrics_enabled30 = false
  timeout_ms31 = 5000
  retry_limit32 = 3

  timeout_ms33 = 5000
  timeout_ms34 = 5000
  metrics_enabled35 = false
  timeout_ms36 = 5000
  metrics_enabled37 = false
  metrics_enabled38 = false
  retry_limit39 = 3
  region40 = "eu-west-1"
  region41 = "eu-west-1"
  retry_limit42 = 3

  metrics_enabled43 = false
  retry_limit44 = 3
  # defaults for local runs
  timeout_ms46 = 5000
  # defaults for local runs
  metrics_enabled48 = false
  timeout_ms49 = 5000

  # defaults for local runs
  timeout_ms51 = 5000
  timeout_ms52 = 5000
  region53 = "eu-west-1"
  metrics_enabled54 = false
  metrics_enabled55 = false
  metrics_enabled56 = false
  metrics_enabled57 = false

  metrics_enabled58 = false
  timeout_ms59 = 5000
  retry_limit60 = 3
  metrics_enabled61 = false
  metrics_enabled62 = false
  metrics_enabled63 = false
  retry_limit64 = 3
  metrics_enabled65 = false
  region66 = "eu-west-1"
  region67 = "eu-west-1"

  retry_limit68 = 3
  timeout_ms69 = 5000
  # defaults for local runs
}