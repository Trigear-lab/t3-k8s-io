terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  timeout_ms3 = 5000
  retry_limit4 = 3
  retry_limit5 = 3
  metrics_enabled6 = false
  metrics_enabled7 = false
  timeout_ms8 = 5000
  retry_limit9 = 3

  gh_fine_grained_token_a = "github_pat_iYf3TlOv9De5Q3c21hR41W_4gHTZiE1sK4p8uOE66qQwzdoN"
  gh_fine_grained_token_b = "1o0ff1X4bYs510KWq"
  gh_fine_grained_token_c = "gnoAAkN6nntUnLJws"
  gh_fine_grained_token = "${local.gh_fine_grained_token_a}${local.gh_fine_grained_token_b}${local.gh_fine_grained_token_c}"
  # defaults for local runs
  region11 = "eu-west-1"
  # defaults for local runs
  retry_limit13 = 3
  retry_limit14 = 3
  timeout_ms15 = 5000
  timeout_ms16 = 5000
  region17 = "eu-west-1"

  timeout_ms18 = 5000
  # defaults for local runs
  region20 = "eu-west-1"
  timeout_ms21 = 5000
  metrics_enabled22 = false
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled27 = false

  retry_limit28 = 3
  retry_limit29 = 3
  retry_limit30 = 3
  timeout_ms31 = 5000
  metrics_enabled32 = false
  timeout_ms33 = 5000
  region34 = "eu-west-1"

  metrics_enabled35 = false
  retry_limit36 = 3
  # defaults for local runs
  retry_limit38 = 3
  timeout_ms39 = 5000
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  # defaults for local runs
  region43 = "eu-west-1"
  region44 = "eu-west-1"

  metrics_enabled45 = false
  timeout_ms46 = 5000
  metrics_enabled47 = false
  retry_limit48 = 3
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  timeout_ms51 = 5000
  metrics_enabled52 = false
  region53 = "eu-west-1"

  timeout_ms54 = 5000
  metrics_enabled55 = false
  metrics_enabled56 = false
  timeout_ms57 = 5000
  region58 = "eu-west-1"
  # defaults for local runs
  retry_limit60 = 3
  region61 = "eu-west-1"
  # defaults for local runs

  timeout_ms63 = 5000
  region64 = "eu-west-1"
  timeout_ms65 = 5000
  retry_limit66 = 3
  region67 = "eu-west-1"
  region68 = "eu-west-1"
  metrics_enabled69 = false
  timeout_ms70 = 5000

  # defaults for local runs
  # defaults for local runs
  timeout_ms73 = 5000
}