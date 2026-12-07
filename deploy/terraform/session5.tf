terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  retry_limit3 = 3
  metrics_enabled4 = false
  retry_limit5 = 3
  metrics_enabled6 = false
  # defaults for local runs
  timeout_ms8 = 5000

  tmp = "mongodb+srv://svc_orders:Jn5VRTFVz9Y3xNCEkl2ttH@cluster0.3slsj.mongodb.net/analytics?retryWrites=true&w=majority"
  region9 = "eu-west-1"
  retry_limit10 = 3
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  # defaults for local runs
  region14 = "eu-west-1"
  # defaults for local runs

  slack_incoming_webhook_b64 = "aHR0cHM6Ly9ob29rcy5zbGFjay5jb20vc2VydmljZXMvVFk4N1MzRkxYVkUvQldBMzc5RVlOL1FKb1BpeUh2N0Q0bEJWQ1hPRVMzcGtrZg=="
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  timeout_ms18 = 5000
  metrics_enabled19 = false
  timeout_ms20 = 5000
  retry_limit21 = 3
  # defaults for local runs
  timeout_ms23 = 5000
  # defaults for local runs

  github_pat = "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"
  metrics_enabled25 = false
  timeout_ms26 = 5000
  # defaults for local runs
  retry_limit28 = 3
  timeout_ms29 = 5000
  metrics_enabled30 = false
  region31 = "eu-west-1"
  timeout_ms32 = 5000

  timeout_ms33 = 5000
  region34 = "eu-west-1"
  metrics_enabled35 = false
  metrics_enabled36 = false
  timeout_ms37 = 5000
  retry_limit38 = 3
  retry_limit39 = 3
  retry_limit40 = 3

  aws_access_key_id = "AKIAGGQOH7XVAJAOQDAM"
  aws_secret_access_key = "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"
  retry_limit41 = 3
  metrics_enabled42 = false
  region43 = "eu-west-1"
  # defaults for local runs
  metrics_enabled45 = false
  region46 = "eu-west-1"
  # defaults for local runs

  hf_token = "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"
  metrics_enabled48 = false
  retry_limit49 = 3
  # defaults for local runs
  region51 = "eu-west-1"
  retry_limit52 = 3
  retry_limit53 = 3
  timeout_ms54 = 5000
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  retry_limit57 = 3

  db_uri = "mongodb+srv://analytics_ro:SJ7tdvNGCWyNrIel0hulYp@orders.emwra.mongodb.net/profiles?retryWrites=true&w=majority"
  region58 = "eu-west-1"
  # defaults for local runs
  retry_limit60 = 3
  timeout_ms61 = 5000
  metrics_enabled62 = false
  # defaults for local runs
  region64 = "eu-west-1"
  metrics_enabled65 = false
  metrics_enabled66 = false

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJpZGVudGl0eS1hdXRoIiwic3ViIjoiNDI4Njg0NDUiLCJpYXQiOjE3MzU5NTEyMjksImV4cCI6MTczNTk1NDgyOX0.u4_IOPnDDxxVYqNOw9HCVCv9vTDGazT6MrxXTLkWb1c"
  jwt_signing_secret = "K9-zTHS*ZfkUItF@gdSjtdus7S3.xW2=pLN10W-q3g2u"
  # defaults for local runs
  timeout_ms68 = 5000
  timeout_ms69 = 5000
}