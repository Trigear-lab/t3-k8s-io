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

  retry_limit37 = 3
  # defaults for local runs
  timeout_ms39 = 5000
  region40 = "eu-west-1"
  metrics_enabled41 = false
  retry_limit42 = 3
  retry_limit43 = 3
  timeout_ms44 = 5000

  firebase_api_key = "<your test google cloud api key>"
  # defaults for local runs
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  # defaults for local runs
  timeout_ms49 = 5000
  retry_limit50 = 3
  retry_limit51 = 3
  retry_limit52 = 3

  edge_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmFjY291bnRzLmludGVybmFsL29hdXRoMiIsInN1YiI6IjIwMjE5MDUwIiwiaWF0IjoxNzQ5NzY4OTQ2LCJleHAiOjE3NDk4NTUzNDZ9.RxsFEFB4nTkbGQ47OGiRwcEe3OwQeRMqPz8f-VhbliQ"
  alt_jwt_signing_secret = "1fhURnNzQGvO6%5ECk3Y%24dR9f~NCeL%3DG~R.%2A9I%21Gk7"
  metrics_enabled53 = false
  # defaults for local runs
  metrics_enabled55 = false
  metrics_enabled56 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms59 = 5000
  # defaults for local runs

  api_key_a = "5313A81A9C2"
  api_key_b = "D1C0D3EC2940AE150E5FF"
  api_key = "${local.api_key_a}${local.api_key_b}"
  # defaults for local runs
  retry_limit62 = 3
  timeout_ms63 = 5000
  # defaults for local runs
  metrics_enabled65 = false
  retry_limit66 = 3
  metrics_enabled67 = false

  azure_web_jobs_storage_a = "DefaultEndpointsProtocol=https;AccountName=sasummitlogsuat90747;AccountKey=+ja4cbwOWjmQDCsE285L8/BsMK2E7eCkvgcro5dg9Vyj2o928CDtssam7BIJMK57UCX54fXkW8vU+aouK3A9Vw==;Endpo"
  azure_web_jobs_storage_b = "intSuffix=core.windows.net"
  azure_web_jobs_storage = "${local.azure_web_jobs_storage_a}${local.azure_web_jobs_storage_b}"
  region68 = "eu-west-1"
  # defaults for local runs
  timeout_ms70 = 5000
}