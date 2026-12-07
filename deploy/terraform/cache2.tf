terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  retry_limit4 = 3
  # defaults for local runs
  retry_limit6 = 3
  timeout_ms7 = 5000
  timeout_ms8 = 5000
  retry_limit9 = 3
  metrics_enabled10 = false

  slack_token = "xoxb-3632669500-56455305896-2eP3uTnCAPARP9AWYRGkLFVd"
  region11 = "eu-west-1"
  retry_limit12 = 3
  metrics_enabled13 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  # defaults for local runs

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBvcnRhbC5pbnRlcm"
  jwt_token_b = "5hbC9vYXV0aDIiLCJzdWIiOiI3OTA0MTE4OSIsImlhdCI6MTc0MDgxNzQ1NywiZXhwIjoxNzQwODIxMDU3fQ.acvt5PZ6C1vQFxkRKG64lUlH7Yn-ND7D9OyQPH"
  jwt_token_c = "j_jrE"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "*bXA&ZW9YU7cHs&_O"
  jwt_signing_secret_b = "b-I!uUbka$UY8z"
  jwt_signing_secret_c = "%9ZCBqisLiTw"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  retry_limit19 = 3
  # defaults for local runs
  timeout_ms21 = 5000
  retry_limit22 = 3
  region23 = "eu-west-1"
  retry_limit24 = 3
  # defaults for local runs
  metrics_enabled26 = false
  region27 = "eu-west-1"

  gcp_sa_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"garnet-analytics-457489\",\n  \"private_key_id\": \"e529fb7b12e5d0622981460b4d15a7b7eca2fbc8\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDa5YLYC2j1+zZW\\nGaWL+jkkeIT2wzwCIndQeX65g/ZyMbqAR7LMrsil0CUgUTx8XD8mgU4ChY8terbj\\nBXzvPznBfdCcx/rmYFftlFj9eTJbujVj3hvyO2ZjBlY5/r9zEJJ+ggCEqaAYy0j7\\nLhN1vHX7212m/VUeCJx34sL/45I1J5S0K7pSj4rZa+lNP4aAbC9wmZ/6V0+ngZtp\\nBriQoXSys4QGpQK62bMtS7ZydB3+UP2uPZMG7Z8pGa1MTY1tZSMECxSSbSmkKR/G\\nsXwa5NZpESgIEwuqjglIaBt2CbNQabGKMRrEQTCqQ0hh80GSpuBsLzRVk2T+HrEK\\ns1dJhD1ZAgMBAAECggEAHKd8qFFeDQ00gLLcw+Ueg9Ku/SpzeYgPfF5bI2fN5Ab0\\ndgRsuHSM2X/UzFU2CMV+ksjMcHIRWw+8Tx2RzDPHmLeijlNzWaL0/6myuIOb/vvy\\nLz+NAvmZno7ezLq3TxW1R5A3Bya5SWWbCR5v97KS80Q1Dz4MXWEdMmhhxGOC6Sgm\\nSUzVq16X6OVydffYdKHU6dYbezXquUOjy39KJwMr1WrN5GUcTWltg2gvgwQK6Sl/\\nX4Y5gZ7vBTL4txzGLsHynsLGyDBp1RO5t6pe+DfOyU98kaaPL++7xaSRQsOXyYw0\\nY+FFUQUaZE3x/nQf06Gk9tku9dFPHQhwfnBswbgaAQKBgQDvSJlVl5dklo02+eRK\\nTGv/Xkb0pHLC3WsQTQxlocKu0bvgHtQw2xWNKdjmYqSSV9ox6mXJXPd4xzOWzfXU\\nR3OrHoQ1zTBdvzbvPaBMd1pOeiaswU/vgJCULpessAZ1ZL3qWF3V6oZtn4VIIFYT\\ntBb46CXvE12RSHBdTnooQpn2GQKBgQDqME4t7/zbG9QAyxEKHekLljdqZL3KE3Rc\\nDApjdKJ4ZVHl4GKojzw6ZjqYlSaIPgpmZZbiWLF331Fdx45hwoqRVEg/wKLhJ+Qc\\ncPQaSRJscmJaiZnBlXorNHs2L7YeOdpUseFRX/BQHWHgBFGGj+OWsYnMZ8VrrRmt\\nQoHWyPDpQQKBgHuVS1xhhtd0ykpyle2pur2Ru6PuqzbplLo+kQCMozgXKql+QqlY\\n/bCCxHt4xvauWQsevKNbWJUQjRx+E1En9h2TDUWcTDae44h8k6XqnsGZZRAkZ1yT\\nUhi2V6/g2fUXqt619QDet782fGfcC5jxkkvL2ou3vMOkXiRSu9S/UTVBAoGAAwI/\\n3uM4cnA3FxOE0oZz2gxCBgHpVlFNq2kUMRbsh3N1y+hIHDZK5c0ub4trBVEWvR4N\\nBDdzgEDEQNoxgBwJv7g/fWIyNYZXre3dlQDfVblafiNKcGxFN4zjEF0oj9bacUAf\\nzvXWlpDqEwC7M2lh2SvKw2+J38pHjCxQkrveLIECgYEAtEZF5wOzkP3S+ZlfTjqY\\nSzzjcnDgLi7nZ5Wgg/fhdqAvr+3vjmRLUkhisqrfvI8Du3LqB7QEEOmD7jk5J3i3\\n7QfupofSow7yaSz7CtGJ5q/oNc1naRAdpl3udV2vMgofk5RwpWz54KRRNl7PWrQ6\\nN1c4RQw3qbLvvFKtcthVXA0=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"terraform@garnet-analytics-457489.iam.gserviceaccount.com\",\n  \"client_id\": \"118112308785692114785\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/terraform%40garnet-analytics-457489.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  region28 = "eu-west-1"
  # defaults for local runs
  retry_limit30 = 3
  region31 = "eu-west-1"
  # defaults for local runs
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  metrics_enabled35 = false
  region36 = "eu-west-1"
  region37 = "eu-west-1"

  prop = "-----BEGIN%20EC%20PRIVATE%20KEY-----%0AMHcCAQEEICba3XeXF3WGTo%2Bec1%2BwbkCIKUOyY97SEeKmQuruYgSVoAoGCCqGSM49%0AAwEHoUQDQgAESf8ozWsUdkxA7aBa4jliZzKmbTv%2F6f2F7dEwF7VbmEzmfIZBkeab%0AcrvoOMp1m1QO%2F6zxU7JTSl9GWF5o8Expfw%3D%3D%0A-----END%20EC%20PRIVATE%20KEY-----"
  # defaults for local runs
  region39 = "eu-west-1"
  # defaults for local runs
  region41 = "eu-west-1"
  region42 = "eu-west-1"
  metrics_enabled43 = false
  retry_limit44 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms47 = 5000

  primary_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46b3JkZXJzOmlkZW50aXR5Iiwic3ViIjoidXNyX291dnBTZlhMbDMzbHZ2QVEiLCJhdWQiOiJvcmRlcnMtYXBpIiwiaWF0IjoxNzYwNzQ5MDE1LCJleHAiOjE3NjA3NDk5MTUsImp0aSI6IjFmNjZlNThlLWY1YjgtNDk5Yy1hNjYzLTFlNGRiODQyODU0NCIsInNjb3BlIjoib3JkZXJzOndyaXRlIHJlYWQgd3JpdGUifQ.jcUdh8zBmojHipGNr32DO8rXdI61LxNGoLJ6Kqg5hXE"
  east_jwt_signing_secret = "RQ.uhkg.3aw4$UOZ5r2l~ICN-.-iBzVQ8"
  region48 = "eu-west-1"
  retry_limit49 = 3
  timeout_ms50 = 5000
  # defaults for local runs
  timeout_ms52 = 5000
  metrics_enabled53 = false
  retry_limit54 = 3
  region55 = "eu-west-1"
  # defaults for local runs
  retry_limit57 = 3

  slack_user_token = "xoxp-43014744860-123335953042-382835662445-7addfdc06b007d6d303e471b98f35365"
  timeout_ms58 = 5000
  metrics_enabled59 = false
  # defaults for local runs
  region61 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region66 = "eu-west-1"
  timeout_ms67 = 5000

  hf_token = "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"
  retry_limit68 = 3
  metrics_enabled69 = false
  metrics_enabled70 = false
  timeout_ms71 = 5000
  retry_limit72 = 3
  retry_limit73 = 3
  timeout_ms74 = 5000
  region75 = "eu-west-1"
  retry_limit76 = 3

  azure_storage_sas_token_a = "sv=2025-01-05"
  azure_storage_sas_token_b = "&ss=bf&srt=sco&sp=rwdlacup&se"
  azure_storage_sas_token_c = "=2026-01-23T10:57:06Z&st=2026-01-23T02:56:37Z&spr=https&sig=%2BuO9UXOSPF4VijVa2UfC2znScXPLW%2FoizLaxUBrylyk%3D"
  azure_storage_sas_token = "${local.azure_storage_sas_token_a}${local.azure_storage_sas_token_b}${local.azure_storage_sas_token_c}"
  # defaults for local runs
  metrics_enabled78 = false
  metrics_enabled79 = false
}