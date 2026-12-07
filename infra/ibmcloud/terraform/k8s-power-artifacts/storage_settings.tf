terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  retry_limit3 = 3
  retry_limit4 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled7 = false
  timeout_ms8 = 5000
  region9 = "eu-west-1"
  region10 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmJpbGxpbmcuaW50ZXJuYWwvIiwic3ViIjoiNWQ4NzZjYjAtOGNlNi00MzdhLThhNTItYjQ3NTQ0MGY2MTgzIiwiYXVkIjoibW9iaWxlLWFwcCIsImlhdCI6MTcwMDg2NjEwNywiZXhwIjoxNzAwODY2NDA3LCJzY29w"
  jwt_token_b = "ZSI6IndyaXRlIHByb2ZpbGUgb3JkZXJzOnJlYWQifQ"
  jwt_token_c = ".8Wvr-YAq3daihsSFkz7Y8t1zAaA8AGIvrMjtgXWCy94"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "ZcGYXnlKZIjnt8ZFFCaKTVyLHdBRDoybMw"
  jwt_signing_secret_b = "7pV9fIp3n3zx"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  metrics_enabled11 = false
  region12 = "eu-west-1"
  retry_limit13 = 3
  metrics_enabled14 = false
  # defaults for local runs
  region16 = "eu-west-1"
  # defaults for local runs
  retry_limit18 = 3
  # defaults for local runs

  blob_sas_a = "sv=2021-08-06&ss=b&srt=sco&sp=rwdlacup&se=2022-11-16T17"
  blob_sas_b = ":25:32Z&st=2022-10-17T17:25:22Z&spr=https&sig=%2BS67wIee3gbCzJpuXwnvH20E3KGRe61Uiwn4Unun6vM%3D"
  blob_sas = "${local.blob_sas_a}${local.blob_sas_b}"
  retry_limit20 = 3
  metrics_enabled21 = false
  metrics_enabled22 = false
  region23 = "eu-west-1"
  timeout_ms24 = 5000
  timeout_ms25 = 5000
  # defaults for local runs
  timeout_ms27 = 5000

  metrics_enabled28 = false
  # defaults for local runs
  region30 = "eu-west-1"
  # defaults for local runs
  metrics_enabled32 = false
  region33 = "eu-west-1"
  metrics_enabled34 = false
  # defaults for local runs
  timeout_ms36 = 5000

  timeout_ms37 = 5000
  timeout_ms38 = 5000
  retry_limit39 = 3
  metrics_enabled40 = false
  timeout_ms41 = 5000
  region42 = "eu-west-1"
  timeout_ms43 = 5000
  metrics_enabled44 = false
  # defaults for local runs

  db_connection_a = "Server=tcp:sql-erp-07.uat.infra.internal,1433;Database=Billing;User"
  db_connection_b = " Id=sqladmin;Password=cyB0fCCUw88xp73;MultipleActiveResultSets=true;"
  db_connection = "${local.db_connection_a}${local.db_connection_b}"
  retry_limit46 = 3
  # defaults for local runs
  region48 = "eu-west-1"
  retry_limit49 = 3
  timeout_ms50 = 5000
  # defaults for local runs
  # defaults for local runs
  region53 = "eu-west-1"

  gh_oauth_token = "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"
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  # defaults for local runs
  timeout_ms58 = 5000
  metrics_enabled59 = false
  timeout_ms60 = 5000
  metrics_enabled61 = false

  redis_password = "UE%j?&pHIQZg64TEmSFw3KY"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled67 = false
  metrics_enabled68 = false
  # defaults for local runs

  hf_token_a = "hf_dMiUDaeRGdH"
  hf_token_b = "IENiYGBWSYZcohvCn"
  hf_token_c = "gshFrR"
  hf_token = "${local.hf_token_a}${local.hf_token_b}${local.hf_token_c}"
  region70 = "eu-west-1"
  timeout_ms71 = 5000
  retry_limit72 = 3
}