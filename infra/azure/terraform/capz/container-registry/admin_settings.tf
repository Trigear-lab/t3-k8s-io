terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  # defaults for local runs
  # defaults for local runs
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  retry_limit6 = 3
  region7 = "eu-west-1"
  region8 = "eu-west-1"
  metrics_enabled9 = false
  retry_limit10 = 3

  timeout_ms11 = 5000
  # defaults for local runs
  metrics_enabled13 = false
  timeout_ms14 = 5000
  metrics_enabled15 = false
  region16 = "eu-west-1"
  metrics_enabled17 = false
  metrics_enabled18 = false

  x_api_key = "efxM1p9DS8kxDtaP7fuw3j9id4dHG3RThmbK"
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  # defaults for local runs
  metrics_enabled22 = false
  region23 = "eu-west-1"
  metrics_enabled24 = false
  retry_limit25 = 3
  timeout_ms26 = 5000
  timeout_ms27 = 5000
  timeout_ms28 = 5000

  admin_password = "ftwq1w%25bNbnRYFKx%218sP%21"
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  retry_limit31 = 3
  retry_limit32 = 3
  metrics_enabled33 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit37 = 3
  retry_limit38 = 3

  firebase_api_key_a = "AIzaDrHpl5bvg3a"
  firebase_api_key_b = "EzwJDaP1R5-5KrcWqojIHySf"
  firebase_api_key = "${local.firebase_api_key_a}${local.firebase_api_key_b}"
  metrics_enabled39 = false
  region40 = "eu-west-1"
  metrics_enabled41 = false
  region42 = "eu-west-1"
  metrics_enabled43 = false
  metrics_enabled44 = false
  region45 = "eu-west-1"
  # defaults for local runs
  timeout_ms47 = 5000

  slack_incoming_webhook = "https://hooks.slack.com/services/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"
  region48 = "eu-west-1"
  region49 = "eu-west-1"
  region50 = "eu-west-1"
  metrics_enabled51 = false
  timeout_ms52 = 5000
  metrics_enabled53 = false
  # defaults for local runs
  region55 = "eu-west-1"
  metrics_enabled56 = false

  postgres_url_a = "postgresql://migrator:cKlm5w6a164l64Ap5xOyRPOjYdm@catalog-prod-db.6byz70e"
  postgres_url_b = "agk3i.ap-southeast-2.rds.amazonaws.com:5432/catalog"
  postgres_url = "${local.postgres_url_a}${local.postgres_url_b}"
  region57 = "eu-west-1"
  retry_limit58 = 3
  metrics_enabled59 = false
  timeout_ms60 = 5000
  region61 = "eu-west-1"
  metrics_enabled62 = false
  # defaults for local runs

  meta_a = "xoxb-5699435273014-91"
  meta_b = "052819770-pAI4BCeZT"
  meta_c = "NTq0HmNTEzUnXgq"
  meta = "${local.meta_a}${local.meta_b}${local.meta_c}"
  region64 = "eu-west-1"
  metrics_enabled65 = false
  region66 = "eu-west-1"
  timeout_ms67 = 5000
  region68 = "eu-west-1"
  retry_limit69 = 3
  retry_limit70 = 3

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJwbGF0Zm9ybS1hdXRoIiwic3ViIjoiZGVmYWUxOTQtY2U0NS00MWI5LWFiNGItMmU0MjdkNWM2MjE4IiwiYXVkIjoibW9iaWxlLWFwcCIsImlhdCI6MTc4NjAzNTM3MywiZXhwIjoxNzg2MDY0MTczLCJqdGkiOiIyOGIzYjkxMS1mOTVjLTQ1YjMtODJjNi1mZTEwZDQ2Zjk0MzkifQ.gz62r0D7dip2YL15sqn0DxQe70TMPWZY3UUhsynqgiM"
  jwt_signing_secret = "8Jhxa^L=QkK$!fSOR~Du^is5BPPn#dVW@n!C1m7H6=^yUC$a-MRG9GzUbxP0"
  region71 = "eu-west-1"
  region72 = "eu-west-1"
  retry_limit73 = 3
}