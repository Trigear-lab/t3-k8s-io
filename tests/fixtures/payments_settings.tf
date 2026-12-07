terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  # defaults for local runs
  retry_limit4 = 3
  region5 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  apns_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIJLapXYly4RGc8LDh9KGtoSNl1tzd1LRx3UznmZ3G4EYoAoGCCqGSM49\nAwEHoUQDQgAEg29JAoddhexXmCmJibGi8YN6qoGGRV2TnLQzeuab1kEQ8SeEGVj2\n5+nAUzGONPwsbB+pIiR7Lu2Z5xK8FYU5UA==\n-----END EC PRIVATE KEY-----"
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  retry_limit13 = 3
  retry_limit14 = 3
  region15 = "eu-west-1"
  retry_limit16 = 3
  region17 = "eu-west-1"
  retry_limit18 = 3
  metrics_enabled19 = false

  staging_field = "WCAp3kEsUGFYExJYA2FkQyFNbIzOt60sUKmJqydBNh275"
  metrics_enabled20 = false
  metrics_enabled21 = false
  # defaults for local runs
  retry_limit23 = 3
  # defaults for local runs
  # defaults for local runs
  region26 = "eu-west-1"
  timeout_ms27 = 5000

  seed_str_a = "5d70b06cbd220c094f42e0b949439150b7"
  seed_str_b = "969c1414e98f9d21"
  seed_str_c = "b81801cb82686e"
  seed_str = "${local.seed_str_a}${local.seed_str_b}${local.seed_str_c}"
  timeout_ms28 = 5000
  metrics_enabled29 = false
  region30 = "eu-west-1"
  # defaults for local runs
  retry_limit32 = 3
  # defaults for local runs
  region34 = "eu-west-1"
  metrics_enabled35 = false
  retry_limit36 = 3

  gh_pat_a = "ghp_GrvKP6Uw"
  gh_pat_b = "jLcRpnIvDpyAuUShzM0rTn3"
  gh_pat_c = "OLroL"
  gh_pat = "${local.gh_pat_a}${local.gh_pat_b}${local.gh_pat_c}"
  timeout_ms37 = 5000
  retry_limit38 = 3
  metrics_enabled39 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit42 = 3
  region43 = "eu-west-1"
  timeout_ms44 = 5000

  sas_token = "sv=2021-06-08&ss=bfqt&srt=co&sp=rwdlac&se=2023-01-19T21:24:01Z&st=2022-01-19T21:23:37Z&spr=https&sig=YllhfwEB65bQObZuUpPP7Qh7pHYYx%2Bj5i139dN6Biws%3D"
  metrics_enabled45 = false
  region46 = "eu-west-1"
  timeout_ms47 = 5000
  metrics_enabled48 = false
  metrics_enabled49 = false
  region50 = "eu-west-1"
  timeout_ms51 = 5000
  metrics_enabled52 = false
  region53 = "eu-west-1"

  region54 = "eu-west-1"
  retry_limit55 = 3
  timeout_ms56 = 5000
  retry_limit57 = 3
  region58 = "eu-west-1"
  # defaults for local runs
  region60 = "eu-west-1"
  timeout_ms61 = 5000

  region62 = "eu-west-1"
  # defaults for local runs
  timeout_ms64 = 5000
  region65 = "eu-west-1"
  retry_limit66 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled71 = false

  timeout_ms72 = 5000
  metrics_enabled73 = false
  timeout_ms74 = 5000
}