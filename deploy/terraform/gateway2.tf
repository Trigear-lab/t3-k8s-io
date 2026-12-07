terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled5 = false
  retry_limit6 = 3
  region7 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms10 = 5000

  gh_fine_grained_token_a = "github_pat_kfvtmT9DO4"
  gh_fine_grained_token_b = "UMhP8sWoZN"
  gh_fine_grained_token_c = "9A_ZzVqJdTjb7UXOsKfrPEtaO2ODN3i0Piz9Elpvhdgcby0lXfROw6nL5KVbME"
  gh_fine_grained_token = "${local.gh_fine_grained_token_a}${local.gh_fine_grained_token_b}${local.gh_fine_grained_token_c}"
  region11 = "eu-west-1"
  metrics_enabled12 = false
  metrics_enabled13 = false
  metrics_enabled14 = false
  timeout_ms15 = 5000
  retry_limit16 = 3
  retry_limit17 = 3
  # defaults for local runs
  metrics_enabled19 = false

  slack_token = "xoxp-697630637966-84504783687-8309399461-c8f82fb1d7a2f4a28c9e6b79c52c4098"
  timeout_ms20 = 5000
  retry_limit21 = 3
  # defaults for local runs
  retry_limit23 = 3
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  retry_limit26 = 3
  # defaults for local runs
  metrics_enabled28 = false

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmJpbGxpbmcuaW50ZXJuYWwvIiwic3ViIjoidXNyX2h1aDZwSkpFYTA3Sk1ocXUiLCJpYXQiOjE3NjczMTUyNzcsImV4cCI6MTc2NzMxNTU3N30.KstiO9iNMTgcQ0FQsh62CLTtTZshZGz2zyGZuTtx_vk"
  jwt_signing_secret = "gG%25%24~%21%2131%5EVUQPZ04%24fio3j%40%3D4f8%2A%3DTm0AdA%26%26DG8aqmkB_0ufwx~iRWes3LYmi"
  # defaults for local runs
  timeout_ms30 = 5000
  metrics_enabled31 = false
  region32 = "eu-west-1"
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  retry_limit36 = 3
  # defaults for local runs

  retry_limit38 = 3
  timeout_ms39 = 5000
  metrics_enabled40 = false
  timeout_ms41 = 5000
  retry_limit42 = 3
  # defaults for local runs
  metrics_enabled44 = false
  metrics_enabled45 = false
  # defaults for local runs
  timeout_ms47 = 5000

  timeout_ms48 = 5000
  retry_limit49 = 3
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  region52 = "eu-west-1"
  metrics_enabled53 = false
  metrics_enabled54 = false
  retry_limit55 = 3

  # defaults for local runs
  timeout_ms57 = 5000
  timeout_ms58 = 5000
  region59 = "eu-west-1"
  retry_limit60 = 3
  region61 = "eu-west-1"
  # defaults for local runs

  # defaults for local runs
  # defaults for local runs
  region65 = "eu-west-1"
  metrics_enabled66 = false
  timeout_ms67 = 5000
  # defaults for local runs
  region69 = "eu-west-1"
  # defaults for local runs
  region71 = "eu-west-1"
  region72 = "eu-west-1"

  timeout_ms73 = 5000
  metrics_enabled74 = false
  retry_limit75 = 3
}