terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  metrics_enabled3 = false
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  # defaults for local runs
  region7 = "eu-west-1"
  retry_limit8 = 3

  metrics_enabled9 = false
  retry_limit10 = 3
  retry_limit11 = 3
  timeout_ms12 = 5000
  retry_limit13 = 3
  region14 = "eu-west-1"
  timeout_ms15 = 5000
  timeout_ms16 = 5000
  region17 = "eu-west-1"
  metrics_enabled18 = false

  arg0 = "mongodb+srv://app_ro:KKoNT2ig7923188LuKWTRNTkiAtWAuA@cluster0.2d5zj.mongodb.net/analytics?retryWrites=true&w=majority&appName=events-api"
  metrics_enabled19 = false
  # defaults for local runs
  region21 = "eu-west-1"
  # defaults for local runs
  metrics_enabled23 = false
  # defaults for local runs
  timeout_ms25 = 5000
  region26 = "eu-west-1"

  slack_webhook = "https%3A%2F%2Fhooks.slack.com%2Fservices%2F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"
  timeout_ms27 = 5000
  metrics_enabled28 = false
  metrics_enabled29 = false
  metrics_enabled30 = false
  timeout_ms31 = 5000
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  retry_limit36 = 3

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJpZGVudGl0eS1hdXRoIiwic3ViIjoiMTIyNDQxMDYiLCJpYXQiOjE3M"
  jwt_token_b = "zA1OTQzMTMsImV4cCI6MTczMTE5OTExMywianRpIjoiZWFkODJlMTgtMzQ3Yy00ODljLWEyYTYtMGEyYTc1MTc3NzY0In0.wPiGdf3NtLL9jcrr3Pg68MNAnFGCDl6yBpgf363v-QQ"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "gv8o=V9EnsjGUMLp^VNGQAR#"
  jwt_signing_secret_b = "_I&b&8Or8-"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  retry_limit37 = 3
  # defaults for local runs
  timeout_ms39 = 5000
  region40 = "eu-west-1"
  metrics_enabled41 = false
  retry_limit42 = 3
  retry_limit43 = 3
  timeout_ms44 = 5000

  # defaults for local runs
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  # defaults for local runs
  timeout_ms49 = 5000
  retry_limit50 = 3
  retry_limit51 = 3
  retry_limit52 = 3

  metrics_enabled53 = false
  # defaults for local runs
  metrics_enabled55 = false
  metrics_enabled56 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms59 = 5000
  # defaults for local runs

  # defaults for local runs
  retry_limit62 = 3
  timeout_ms63 = 5000
  # defaults for local runs
  metrics_enabled65 = false
  retry_limit66 = 3
  metrics_enabled67 = false

  region68 = "eu-west-1"
  # defaults for local runs
  timeout_ms70 = 5000
}