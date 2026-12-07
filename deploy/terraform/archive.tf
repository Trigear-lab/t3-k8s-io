terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  retry_limit2 = 3
  region3 = "eu-west-1"
  retry_limit4 = 3
  region5 = "eu-west-1"
  metrics_enabled6 = false
  retry_limit7 = 3
  metrics_enabled8 = false

  hugging_face_hub_token_a = "hf_KosiSlhbupDBfH"
  hugging_face_hub_token_b = "JgXsHqYjprvYJVqWTpZU"
  hugging_face_hub_token = "${local.hugging_face_hub_token_a}${local.hugging_face_hub_token_b}"
  retry_limit9 = 3
  retry_limit10 = 3
  # defaults for local runs
  timeout_ms12 = 5000
  retry_limit13 = 3
  # defaults for local runs
  # defaults for local runs
  region16 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguaWRlbnRpdHkuaW50ZXJuYWwiLCJzdWIiOiJiMGFkNjZhZi0xOGFmLTQxMTYtYjM2My01OGRiMDQwMTU4NDIiLCJhdWQiOiJiaWxsaW5nLXNlcnZpY2UiLCJpYXQiOjE3Nzk3NTkw"
  jwt_token_b = "OTYsImV4cCI6MTc3OTc4Nzg5Nn0.qdTw1MDPPcfZZUbOcH5u1TYw35nIVCjunWi9rif2cVE"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "S$34@OJafR%&w1S0O*.x"
  jwt_signing_secret_b = "JoPScY%Z0.0Tk!$YXRLmm2$DKU355kPPx0nS^w%$3R1"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  region19 = "eu-west-1"
  region20 = "eu-west-1"
  # defaults for local runs
  metrics_enabled22 = false
  metrics_enabled23 = false
  region24 = "eu-west-1"
  retry_limit25 = 3
  timeout_ms26 = 5000
  region27 = "eu-west-1"
  metrics_enabled28 = false

  api_key = "mVnucM1RfjCI2hZf8tgGGLCdSsfaN8gwNMrT"
  region29 = "eu-west-1"
  retry_limit30 = 3
  timeout_ms31 = 5000
  metrics_enabled32 = false
  metrics_enabled33 = false
  region34 = "eu-west-1"
  # defaults for local runs
  metrics_enabled36 = false
  metrics_enabled37 = false

  content = "DefaultEndpointsProtocol%3Dhttps%3BAccountName%3Dsabeaconmediatestzcz%3BAccountKey%3DjEwmy0QsXoQWk4HIqYAiUNmE05HwVh998rjvZqi41qWwPNQmKSIPVCIe0CrjyScUC8OWlN%2F6SWTfkHNN5Fp1mA%3D%3D%3BEndpointSuffix%3Dcore.windows.net"
  # defaults for local runs
  retry_limit39 = 3
  region40 = "eu-west-1"
  region41 = "eu-west-1"
  metrics_enabled42 = false
  # defaults for local runs
  retry_limit44 = 3
  # defaults for local runs
  region46 = "eu-west-1"
  region47 = "eu-west-1"

  deploy_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACCF/Nm5TZ0K4JIyqPVXv5ViymDpUJDGcnCvtXQof5uOQgAAAKCBs3rLgbN6\nywAAAAtzc2gtZWQyNTUxOQAAACCF/Nm5TZ0K4JIyqPVXv5ViymDpUJDGcnCvtXQof5uOQg\nAAAEDFbs9K33ux6R5C4ugvpSgondR+Nb+Y15ybj5QZaVvNF4X82blNnQrgkjKo9Ve/lWLK\nYOlQkMZycK+1dCh/m45CAAAAFmRlcGxveUBpcC0xMC0zNC0xNTYtMTABAgMEBQYH\n-----END OPENSSH PRIVATE KEY-----"
  metrics_enabled48 = false
  # defaults for local runs
  region50 = "eu-west-1"
  timeout_ms51 = 5000
  # defaults for local runs
  retry_limit53 = 3
  region54 = "eu-west-1"
  metrics_enabled55 = false

  payload_a = "xoxb-790156594"
  payload_b = "4046-55753562429-LnmuqvOpcuLqhJKfB1eulFmA"
  payload = "${local.payload_a}${local.payload_b}"
  metrics_enabled56 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region60 = "eu-west-1"
  timeout_ms61 = 5000
  retry_limit62 = 3
  # defaults for local runs

  slack_webhook_url_a = "https://hooks.slack.com/services/T3QPWFL4CPZ/B9D1B6586X7"
  slack_webhook_url_b = "/BOwN9yIcx9dgonA8RZUEVLI1"
  slack_webhook_url = "${local.slack_webhook_url_a}${local.slack_webhook_url_b}"
  # defaults for local runs
  timeout_ms65 = 5000
  # defaults for local runs
  retry_limit67 = 3
  retry_limit68 = 3
  region69 = "eu-west-1"
  timeout_ms70 = 5000

  setting_b64 = "aHR0cHM6Ly9ob29rcy5zbGFjay5jb20vc2VydmljZXMvVFRJMjA1VzgwL0JKN1g4MjFOMUZXLzRXR1pJVTh2Q1hTZVVOT0ZoR0E2TVU5MQ=="
  retry_limit71 = 3
  # defaults for local runs
  # defaults for local runs
}