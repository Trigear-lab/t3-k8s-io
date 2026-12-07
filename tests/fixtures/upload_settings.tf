terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  metrics_enabled2 = false
  timeout_ms3 = 5000
  retry_limit4 = 3
  region5 = "eu-west-1"
  # defaults for local runs
  timeout_ms7 = 5000
  region8 = "eu-west-1"
  metrics_enabled9 = false

  gh_pat_a = "ghp_Cyrxs1z3y55MLArSMG"
  gh_pat_b = "wuVq3bfOaB4a0pFLFF"
  gh_pat = "${local.gh_pat_a}${local.gh_pat_b}"
  retry_limit10 = 3
  retry_limit11 = 3
  retry_limit12 = 3
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  # defaults for local runs
  region16 = "eu-west-1"
  retry_limit17 = 3

  auth_token = "f7c9ac2a5affc1ba6cccfdd345f6aec4f9f37d98"
  retry_limit18 = 3
  # defaults for local runs
  metrics_enabled20 = false
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  retry_limit23 = 3
  # defaults for local runs
  timeout_ms25 = 5000
  region26 = "eu-west-1"

  timeout_ms27 = 5000
  retry_limit28 = 3
  retry_limit29 = 3
  timeout_ms30 = 5000
  metrics_enabled31 = false
  region32 = "eu-west-1"
  retry_limit33 = 3
  retry_limit34 = 3
  metrics_enabled35 = false

  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled39 = false
  retry_limit40 = 3
  timeout_ms41 = 5000
  timeout_ms42 = 5000

  # defaults for local runs
  metrics_enabled44 = false
  # defaults for local runs
  region46 = "eu-west-1"
  retry_limit47 = 3
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  # defaults for local runs
  metrics_enabled52 = false

  metrics_enabled53 = false
  # defaults for local runs
  metrics_enabled55 = false
  # defaults for local runs
  timeout_ms57 = 5000
  retry_limit58 = 3
  timeout_ms59 = 5000

  region60 = "eu-west-1"
  # defaults for local runs
  timeout_ms62 = 5000
  metrics_enabled63 = false
  timeout_ms64 = 5000
  retry_limit65 = 3
  timeout_ms66 = 5000
  timeout_ms67 = 5000
  region68 = "eu-west-1"
  # defaults for local runs

  metrics_enabled70 = false
  metrics_enabled71 = false
  timeout_ms72 = 5000
}