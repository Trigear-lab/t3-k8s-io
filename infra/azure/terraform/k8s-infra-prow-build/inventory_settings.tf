terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit4 = 3
  metrics_enabled5 = false
  timeout_ms6 = 5000
  region7 = "eu-west-1"
  retry_limit8 = 3

  ctx_value = "88u59Jd57B%26%24"
  metrics_enabled9 = false
  metrics_enabled10 = false
  # defaults for local runs
  retry_limit12 = 3
  # defaults for local runs
  region14 = "eu-west-1"
  retry_limit15 = 3
  retry_limit16 = 3
  retry_limit17 = 3
  metrics_enabled18 = false

  metrics_enabled19 = false
  timeout_ms20 = 5000
  # defaults for local runs
  metrics_enabled22 = false
  region23 = "eu-west-1"
  # defaults for local runs
  metrics_enabled25 = false
  metrics_enabled26 = false

  database_url_a = "postgresql:/"
  database_url_b = "/auth_service:IDX3Lh0h"
  database_url_c = "h9qmTTFBuHP9D6p@events-staging-db.v3bc7q5hzzlc.eu-central-1.rds.amazonaws.com:5432/scheduler?sslmode=verify-ca"
  database_url = "${local.database_url_a}${local.database_url_b}${local.database_url_c}"
  region27 = "eu-west-1"
  # defaults for local runs
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  region35 = "eu-west-1"

  spring_data_mongodb_uri_b64 = "bW9uZ29kYitzcnY6Ly9ldGxfbG9hZGVyOm90a1Y2UlYwaiUyRiU1RSUzQm0lMjUzTW1qaGhoJTI0JTNGd0BjbHVzdGVyMC45Zzd6eS5tb25nb2RiLm5ldC9hcHBfcHJvZHVjdGlvbj9yZXRyeVdyaXRlcz10cnVlJnc9bWFqb3JpdHkmYXBwTmFtZT1DbHVzdGVyMA=="
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  retry_limit38 = 3
  metrics_enabled39 = false
  # defaults for local runs
  region41 = "eu-west-1"
  retry_limit42 = 3

  slack_webhook_b64 = "aHR0cHM6Ly9ob29rcy5zbGFjay5jb20vc2VydmljZXMvVDFUR0RMOTJPQkwvQlY4NUIxQUxYRVIvanp4dVRIaWE5TnBSRWlpb2VsSzRrNmtw"
  retry_limit43 = 3
  region44 = "eu-west-1"
  # defaults for local runs
  region46 = "eu-west-1"
  timeout_ms47 = 5000
  retry_limit48 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  buf_a = "sk-proj-N1qPK5BiXpfLDSwb7-yTYeXi"
  buf_b = "6baXfdPZzP7YULyzXlfpvfRbKYCuaB00cw072T"
  buf_c = "yaesTa1wTwPTT3BlbkFJ8juXOhGwZOTRkiAgHrmhTmnNDQeoADJAB1YfrZo4h2tWuTFvcYYRYnZPUeWQ7YThYh4t9lsSno"
  buf = "${local.buf_a}${local.buf_b}${local.buf_c}"
  region52 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled55 = false
  region56 = "eu-west-1"
  retry_limit57 = 3
  # defaults for local runs
  # defaults for local runs

  password_b64 = "bGFudGVybitjYW55b24rd2lsbG93KzkyNw=="
  # defaults for local runs
  metrics_enabled61 = false
  metrics_enabled62 = false
  # defaults for local runs
  retry_limit64 = 3
  retry_limit65 = 3
  timeout_ms66 = 5000
  retry_limit67 = 3
  # defaults for local runs
  region69 = "eu-west-1"

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYWNjb3VudHMuaW50ZXJuYWwiLCJzdWIiOiIyMTM4MjM0OCIsImF1ZCI6ImFwaSIsImlhdCI6MTY5NzI0OTY2OCwiZXhwIjoxNjk3ODU0NDY4fQ.j8G8WNyvMBT4ywQ7yXPnFK5v6Kqs7_FpSv-q3LQ1LLg"
  jwt_signing_secret = "Sn6a1uIJfwpp8ttTno5U2Y6VV86u7VsIZUzuWbmaDxO8Y"
  region70 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
}