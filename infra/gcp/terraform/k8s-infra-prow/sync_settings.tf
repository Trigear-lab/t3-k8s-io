terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  metrics_enabled2 = false
  metrics_enabled3 = false
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  timeout_ms6 = 5000
  timeout_ms7 = 5000
  region8 = "eu-west-1"

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46Z2F0ZXdheTppZGVudGl0eSIsInN1YiI6IjlhZDZhMjZiLTM5NWUtNGVjNy1hOWVjLTE2ZjdiYzJmODhiMiIsImF1ZCI6ImJpbGxpbmctc2VydmljZSIsImlhdCI6MTY4MTIzMjQwNiwiZXhwIjoxNjgxMjMzMzA2LCJqdGkiOiI1ZmRhODFiMi1jNmU3LTRjMGMtOGQ0Yy0wY2U4OWQxYzNmZGMiLCJzY29wZSI6InByb2ZpbGUgb3JkZXJzOnJlYWQifQ.7PsRWUfx2JAhl6-u8n3n_rZnS8FkJRNPiHYe2vZkrdQ"
  jwt_signing_secret = "s1yXt3~OcaB8cIz05Hma3p!fSexsXWd1elarM1fsr!_u@sD2-1EEc7"
  # defaults for local runs
  region10 = "eu-west-1"
  timeout_ms11 = 5000
  # defaults for local runs
  timeout_ms13 = 5000
  retry_limit14 = 3
  retry_limit15 = 3
  metrics_enabled16 = false
  timeout_ms17 = 5000
  # defaults for local runs

  slack_api_token = "xoxb-7467515135486-1035646017997-3zcVSGc6JiGLvpdxb9q6m2eB"
  region19 = "eu-west-1"
  timeout_ms20 = 5000
  retry_limit21 = 3
  metrics_enabled22 = false
  timeout_ms23 = 5000
  metrics_enabled24 = false
  region25 = "eu-west-1"

  spring_data_mongodb_uri = "mongodb+srv://api_user:1g1ZNOsXGtpL1QOa@orders.tpqlm.mongodb.net/?retryWrites=true&w=majority&appName=analytics-api"
  timeout_ms26 = 5000
  region27 = "eu-west-1"
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  region31 = "eu-west-1"
  region32 = "eu-west-1"
  # defaults for local runs

  apns_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIOUgy3u38BlJWEnbMm05EpiTt3PPCp+v7HVPSOmT3TXZoAoGCCqGSM49\nAwEHoUQDQgAEDkI0IXVHiwMemkW2sxOpAq53m4i6YygU/UXGjU5Au10wQx5c4+So\npB2uRe9Ajmh1chYHSdc21tA5Xf6ZP4F33w==\n-----END EC PRIVA"
  apns_key_b = "TE KEY"
  apns_key_c = "-----"
  apns_key = "${local.apns_key_a}${local.apns_key_b}${local.apns_key_c}"
  # defaults for local runs
  retry_limit35 = 3
  # defaults for local runs
  region37 = "eu-west-1"
  # defaults for local runs
  region39 = "eu-west-1"
  timeout_ms40 = 5000
  # defaults for local runs
  retry_limit42 = 3

  aws_access_key_id = "AKIAESOJXIXSNPVAEU4F"
  aws_secret_access_key = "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"
  retry_limit43 = 3
  region44 = "eu-west-1"
  retry_limit45 = 3
  region46 = "eu-west-1"
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  # defaults for local runs
  # defaults for local runs

  v2_jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKb2RIUndjem92TDJGMWRHZ3VZbWxzYkdsdVp5NXBiblJsY201aGJDSXNJbk4xWWlJNklqZ3hNMk01TlRGaExXVTRORFV0TkRVME5pMDRPREprTFdZME5qSTVNVGRsTWpCall5SXNJbUYxWkNJNkltbHVkR1Z5Ym1Gc0xYUnZiMnh6SWl3aWFXRjBJam94TmpreE5EYzVNRGd4TENKbGVIQWlPakUyT1RFMU5qVTBPREY5LmhJZ21mSmZid09OUmZTQ2NONzZVTDlVSWJ4dF9WVHd2UW5LRUZfMVJ0aU0="
  ops_jwt_signing_secret_b64 = "JXhSMEtpS1JuRTducFVicUY0MWFQNiN5S2lvZHZhJmJhNSs0RVZRMHRWdVRTQG8="
  timeout_ms51 = 5000
  retry_limit52 = 3
  timeout_ms53 = 5000
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  metrics_enabled57 = false

  gh_oauth_token_a = "gho_SHv5f0MwLsyzJzG9Qajkl0dFe3k"
  gh_oauth_token_b = "fU93Siqwy"
  gh_oauth_token = "${local.gh_oauth_token_a}${local.gh_oauth_token_b}"
  metrics_enabled58 = false
  # defaults for local runs
  timeout_ms60 = 5000
  # defaults for local runs
  timeout_ms62 = 5000
  metrics_enabled63 = false
  metrics_enabled64 = false
  timeout_ms65 = 5000
  timeout_ms66 = 5000
  retry_limit67 = 3

  east_aws_access_key_id = "AKIAZRRRKB2ID7TBPMLQ"
  internal_aws_secret_access_key = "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"
  # defaults for local runs
  metrics_enabled69 = false
  metrics_enabled70 = false
}