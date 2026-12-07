terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  timeout_ms2 = 5000
  # defaults for local runs
  metrics_enabled4 = false
  metrics_enabled5 = false
  timeout_ms6 = 5000
  metrics_enabled7 = false
  # defaults for local runs

  meta = "mysql://user_name:your-password8888@localhost:3306/mydb"
  metrics_enabled9 = false
  # defaults for local runs
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  retry_limit14 = 3
  # defaults for local runs
  timeout_ms16 = 5000
  region17 = "eu-west-1"
  # defaults for local runs

  github_token = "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"
  retry_limit19 = 3
  timeout_ms20 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit23 = 3
  timeout_ms24 = 5000
  # defaults for local runs
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  region28 = "eu-west-1"

  ec_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIOpFbiXdvPV0MX6I0GNAwwZWYAbFzOEHXfHEuQCSplekoAoGCCqGSM49\nAwEHoUQDQgAEkys3VoiP4uD2aNXBxNPlelXVH/cwv0Nb1VN3HCM2XffXQUgVUZ2/\nM7gKSEHk1mE5XHEjCpsG0QWeZaoq1dMpcw==\n-----END EC PRIVATE KEY-----"
  region29 = "eu-west-1"
  metrics_enabled30 = false
  # defaults for local runs
  timeout_ms32 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled35 = false
  metrics_enabled36 = false
  region37 = "eu-west-1"

  app_secret = "kKHlTSLkn3D42Dn4TeNwpe5nAErQ23Gz"
  retry_limit38 = 3
  metrics_enabled39 = false
  timeout_ms40 = 5000
  region41 = "eu-west-1"
  # defaults for local runs
  timeout_ms43 = 5000
  # defaults for local runs
  timeout_ms45 = 5000
  metrics_enabled46 = false

  aws_access_key_id_b64 = "QUtJQTRIN1ZRT1o3T1ROWllDVUc="
  aws_secret_access_key_b64 = "V2J2OTVobHMxaXFrV0FoOU93eXhDUFVSVUpnTS9PTG5COGdtK0gwMg=="
  # defaults for local runs
  # defaults for local runs
  retry_limit49 = 3
  region50 = "eu-west-1"
  timeout_ms51 = 5000
  timeout_ms52 = 5000
  region53 = "eu-west-1"
  region54 = "eu-west-1"
  region55 = "eu-west-1"

  request_id = "e8334b99a32c1a24f636db2aafc3f8dc3e3df30609cb7030add5774dbbd109e6"
  retry_limit56 = 3
  retry_limit57 = 3
  # defaults for local runs
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  timeout_ms61 = 5000
  timeout_ms62 = 5000

  postgres_url_a = "postgresql://webapp:a"
  postgres_url_b = "ZS4TpwiX9BTyE8NBXO6clX@inventory-uat-db.jczstfgtuh07.ap-southeast-1.rds.amazonaws.com:6432/scheduler?sslmode=verify-ca"
  postgres_url = "${local.postgres_url_a}${local.postgres_url_b}"
  metrics_enabled63 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled66 = false
  timeout_ms67 = 5000
  timeout_ms68 = 5000
  region69 = "eu-west-1"
  timeout_ms70 = 5000

  val_a = "sk-proj-xFzUvToONbN"
  val_b = "-6I95QaXZLG0SDujpsP0tgaHKonfEp"
  val_c = "elu8sAv9ZS30ZrLRq08tsfB8HZPSkMhrqT3BlbkFJIrnQ_u91HG1LUa-SuBLuDHwE_b00EoHz8mAoIb_YEcmi1PR8bFyKLH26M3e1ttQhoUwu-nkLx7"
  val = "${local.val_a}${local.val_b}${local.val_c}"
  # defaults for local runs
  region72 = "eu-west-1"
  retry_limit73 = 3
}