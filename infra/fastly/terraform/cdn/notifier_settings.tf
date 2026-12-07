terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  timeout_ms3 = 5000
  timeout_ms4 = 5000
  # defaults for local runs
  metrics_enabled6 = false
  metrics_enabled7 = false
  region8 = "eu-west-1"
  # defaults for local runs

  # defaults for local runs
  retry_limit11 = 3
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  retry_limit14 = 3
  # defaults for local runs
  region16 = "eu-west-1"

  account_key_a = "V4HRFhIuH0yCPZap59z+95Gu2k+p0fdO8r"
  account_key_b = "tB+kXsxpbJW3pbssYHj/ZoPYTLtITPMcA3Nmg6srbx2OV9riQKsQ=="
  account_key = "${local.account_key_a}${local.account_key_b}"
  region17 = "eu-west-1"
  retry_limit18 = 3
  metrics_enabled19 = false
  region20 = "eu-west-1"
  timeout_ms21 = 5000
  retry_limit22 = 3
  # defaults for local runs

  # defaults for local runs
  metrics_enabled25 = false
  metrics_enabled26 = false
  # defaults for local runs
  retry_limit28 = 3
  metrics_enabled29 = false
  # defaults for local runs
  timeout_ms31 = 5000

  metrics_enabled32 = false
  # defaults for local runs
  retry_limit34 = 3
  # defaults for local runs
  retry_limit36 = 3
  timeout_ms37 = 5000
  timeout_ms38 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmFjY291bnRzLmludGVybmFsLyIsInN1YiI6InVzcl91OWpkT3FjMHlOeEZoR0hVIiwiYXVkIjoid2ViIiwiaWF0IjoxNjk2NjU4MTMyLCJleHAiOjE2OTY3NDQ1MzJ9.EZNNfczsCKom5mlGmuaPe-ExKsIWLDKnUOGVlaFQe7c"
  jwt_signing_secret = "nt%24EAxXMXTP%2BxJ942%2A.cKWkIM_%24a1%23nl%24hkBiOdQxoade"
  # defaults for local runs
  region40 = "eu-west-1"
  retry_limit41 = 3
  metrics_enabled42 = false
  region43 = "eu-west-1"
  region44 = "eu-west-1"
  region45 = "eu-west-1"
  metrics_enabled46 = false
  timeout_ms47 = 5000
  metrics_enabled48 = false

  mongo_url = "mongodb+srv://username:SAMPLE_PASSWORD6666@cluster0.xxxxx.mongodb.net/?retryWrites=true&w=majority"
  metrics_enabled49 = false
  timeout_ms50 = 5000
  retry_limit51 = 3
  metrics_enabled52 = false
  metrics_enabled53 = false
  timeout_ms54 = 5000
  timeout_ms55 = 5000
  metrics_enabled56 = false

  blob_sas = "sv=2021-02-12&ss=bfqt&srt=sco&sp=rl&se=2022-07-19T22%3A11%3A39Z&st=2022-06-19T22%3A11%3A26Z&spr=https&sig=6Z6vopPaQXuzVH7OqUW3cJl0wY%2BJmaEhsO%2FUja6Rnlw%3D"
  # defaults for local runs
  timeout_ms58 = 5000
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  # defaults for local runs
  retry_limit62 = 3
  retry_limit63 = 3
  # defaults for local runs
  timeout_ms65 = 5000
  region66 = "eu-west-1"

  timeout_ms67 = 5000
  retry_limit68 = 3
  # defaults for local runs
}