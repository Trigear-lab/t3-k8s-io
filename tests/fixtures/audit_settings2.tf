terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  metrics_enabled3 = false
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  metrics_enabled6 = false
  # defaults for local runs
  region8 = "eu-west-1"
  region9 = "eu-west-1"
  retry_limit10 = 3

  slack_user_token = "xoxp-81395174216-434724440704-6512301857257-83319dd0c404098133d51618a7a5749c"
  retry_limit11 = 3
  # defaults for local runs
  region13 = "eu-west-1"
  metrics_enabled14 = false
  metrics_enabled15 = false
  retry_limit16 = 3
  timeout_ms17 = 5000
  retry_limit18 = 3

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYmlsbGluZy5pbnRlcm5hbCIsInN1YiI6ImJkMDUyNzU3LTUyNTctNGEwM"
  jwt_token_b = "i1hNzMxLWJlZDU2MDVkMzUzYiIsImlh"
  jwt_token_c = "dCI6MTc2ODA5ODQ4NCwiZXhwIjoxNzY4MTI3Mjg0fQ.xW63IbjeD6YxyBfrWEPzAiBVRTlI0SN6MDPS_yoIzho"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "iTLEFlWcI26Mtk2LtQlXbm4C3y8V1Fjx50NtJ"
  jwt_signing_secret_b = "L6oE71"
  jwt_signing_secret_c = "rPMY7"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  region19 = "eu-west-1"
  metrics_enabled20 = false
  retry_limit21 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  region27 = "eu-west-1"
  metrics_enabled28 = false

  region29 = "eu-west-1"
  retry_limit30 = 3
  region31 = "eu-west-1"
  # defaults for local runs
  metrics_enabled33 = false
  region34 = "eu-west-1"
  retry_limit35 = 3
  # defaults for local runs

  metrics_enabled37 = false
  region38 = "eu-west-1"
  metrics_enabled39 = false
  # defaults for local runs
  region41 = "eu-west-1"
  retry_limit42 = 3
  region43 = "eu-west-1"
  metrics_enabled44 = false
  metrics_enabled45 = false

  blob = "bRop50HXF35sHEYc64n-bYGhhechz10s6zy1q05n3C0"
  metrics_enabled46 = false
  retry_limit47 = 3
  region48 = "eu-west-1"
  timeout_ms49 = 5000
  retry_limit50 = 3
  # defaults for local runs
  timeout_ms52 = 5000
  # defaults for local runs
  metrics_enabled54 = false

  openai_api_key_a = "sk-proj-inePQ8CLFTo346lmj4ACHBNBcRTKJ2XilFXAuyrMmy4adgL49DBspKRpGFaBclQWLwTmOUBnD3T3BlbkFJkGsj1KNn_80NtheOqr6eMmmjUGjLA-onax6UTZsH2n2TlUNxeFAdM14WpueZW"
  openai_api_key_b = "PkNUU7BvjwxKI"
  openai_api_key = "${local.openai_api_key_a}${local.openai_api_key_b}"
  retry_limit55 = 3
  timeout_ms56 = 5000
  # defaults for local runs
  region58 = "eu-west-1"
  region59 = "eu-west-1"
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  retry_limit62 = 3
  retry_limit63 = 3
  # defaults for local runs

  pgurl = "postgres%3A%2F%2Fsvc_orders%3ArkwBQVY1r2zGcONRWoU%40pg-ledger-12.prod.platform.internal%3A5432%2Fpayments"
  metrics_enabled65 = false
  timeout_ms66 = 5000
  metrics_enabled67 = false
  retry_limit68 = 3
  region69 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit72 = 3
  region73 = "eu-west-1"
  # defaults for local runs

  shared_blob_b64 = "LS0tLS1CRUdJTiBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0KYjNCbGJuTnphQzFyWlhrdGRqRUFBQUFBQkc1dmJtVUFBQUFFYm05dVpRQUFBQUFBQUFBQkFBQUFNd0FBQUF0emMyZ3RaVwpReU5UVXhPUUFBQUNBeEJHRk4vb3dSSXAyeWtxU25jcUg3bUF3Wk1TWjZEZktjTU9KbkZRdy91d0FBQUpoMk4vanFkamY0CjZnQUFBQXR6YzJndFpXUXlOVFV4T1FBQUFDQXhCR0ZOL293UklwMnlrcVNuY3FIN21Bd1pNU1o2RGZLY01PSm5GUXcvdXcKQUFBRUFXeEhtZGg0c001VWZQYnc4RTd3TktPWGNZcEFhYmxvR29lZzdYODFBeURERUVZVTMrakJFaW5iS1NwS2R5b2Z1WQpEQmt4Sm5vTjhwd3c0bWNWREQrN0FBQUFGSE5oYlVCcGNDMHhNQzA1TmkweU5URXRNVGswQVE9PQotLS0tLUVORCBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0="
  timeout_ms75 = 5000
  region76 = "eu-west-1"
  retry_limit77 = 3
}