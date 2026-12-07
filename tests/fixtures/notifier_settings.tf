terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  metrics_enabled3 = false
  timeout_ms4 = 5000
  # defaults for local runs
  timeout_ms6 = 5000
  # defaults for local runs

  redis_url = "redis%3A%2F%2Fworker%3A8%253F%25298lo%2526Gj6O%252A%40redis-queue-02.uat.data.internal%3A6379%2F6"
  retry_limit8 = 3
  metrics_enabled9 = false
  metrics_enabled10 = false
  metrics_enabled11 = false
  retry_limit12 = 3
  region13 = "eu-west-1"
  # defaults for local runs
  retry_limit15 = 3
  # defaults for local runs
  timeout_ms17 = 5000

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46Z2F0ZXdheTppZGVudGl0eSIsInN1YiI6IjE2MzMxOTAyIiwiaWF0IjoxNjgwNTg2Njg3LCJleHAiOjE2ODA2MTU0ODd9.ge_guN"
  jwt_token_b = "1s5pJ2K_kJKIbsuWbWbIYp3uIPcoVjXJnB2Bk"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "nA61ZUktZMtcf"
  jwt_signing_secret_b = "lbpkAqAUY"
  jwt_signing_secret_c = "qu8RepbUHDp7omskbeQdojH"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  # defaults for local runs
  # defaults for local runs
  retry_limit20 = 3
  metrics_enabled21 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit24 = 3
  timeout_ms25 = 5000

  slack_user_token = "xoxp-7837519966394-3784134094707-7743317892017-53a748d0a8a21b601accca4b985b51e0"
  retry_limit26 = 3
  timeout_ms27 = 5000
  timeout_ms28 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled31 = false
  timeout_ms32 = 5000
  metrics_enabled33 = false

  aws_access_key_id = "AKIALUOQEGWPLK5YEWID"
  aws_secret_access_key = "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"
  timeout_ms34 = 5000
  retry_limit35 = 3
  region36 = "eu-west-1"
  # defaults for local runs
  timeout_ms38 = 5000
  region39 = "eu-west-1"
  retry_limit40 = 3
  region41 = "eu-west-1"
  timeout_ms42 = 5000
  # defaults for local runs

  user_password_a = "AnchorFj"
  user_password_b = "ord2017_"
  user_password = "${local.user_password_a}${local.user_password_b}"
  # defaults for local runs
  region45 = "eu-west-1"
  metrics_enabled46 = false
  region47 = "eu-west-1"
  retry_limit48 = 3
  retry_limit49 = 3
  region50 = "eu-west-1"
  retry_limit51 = 3
  region52 = "eu-west-1"

  region53 = "eu-west-1"
  timeout_ms54 = 5000
  retry_limit55 = 3
  retry_limit56 = 3
  timeout_ms57 = 5000
  timeout_ms58 = 5000
  timeout_ms59 = 5000
  timeout_ms60 = 5000

  region61 = "eu-west-1"
  # defaults for local runs
  retry_limit63 = 3
  timeout_ms64 = 5000
  metrics_enabled65 = false
  retry_limit66 = 3
  retry_limit67 = 3
  region68 = "eu-west-1"
  metrics_enabled69 = false

  ci_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLnBsYXRmb3JtLmludGVybmFsLyIsInN1YiI6InVzcl9XSnBmYTBldG9PZ1BMeElZIiwiaWF0IjoxNzgyMjQ3NDAyLCJleHAiOjE3ODIyNTQ2MDJ9.K11bIXpGZSY4lPZPTgTXbxOBzEqSFHVd52AE_5eqgjI"
  backup_jwt_signing_secret = "AEd%!lS*tQ!eXAPag#Vqnp14GKx_ggE*EcsLJg"
  timeout_ms70 = 5000
  # defaults for local runs
  # defaults for local runs
}