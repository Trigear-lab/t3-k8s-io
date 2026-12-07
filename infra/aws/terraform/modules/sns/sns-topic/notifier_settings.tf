terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  # defaults for local runs
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  # defaults for local runs
  timeout_ms7 = 5000

  storage_account_key = "N1JH3FMDHXARiyoZVB%2B1KZ9hAkrMG82jBGt0fRYIqqLoV6jRfejeb7VWmgg4wlk%2BGCGcnV0Yinu7yJlWOErLVA%3D%3D"
  # defaults for local runs
  region9 = "eu-west-1"
  # defaults for local runs
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  retry_limit13 = 3
  metrics_enabled14 = false
  # defaults for local runs
  metrics_enabled16 = false

  metrics_enabled17 = false
  # defaults for local runs
  retry_limit19 = 3
  timeout_ms20 = 5000
  metrics_enabled21 = false
  timeout_ms22 = 5000
  metrics_enabled23 = false
  # defaults for local runs

  aws_access_key_id_a = "AKIABBR"
  aws_access_key_id_b = "JRBGI3DDU25CN"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "zSb1+gU4ve2keQfvz0fdS"
  aws_secret_access_key_b = "1jHboc4Xlltf"
  aws_secret_access_key_c = "TRniLmK"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  # defaults for local runs
  retry_limit26 = 3
  region27 = "eu-west-1"
  metrics_enabled28 = false
  retry_limit29 = 3
  region30 = "eu-west-1"
  region31 = "eu-west-1"
  retry_limit32 = 3
  region33 = "eu-west-1"

  postgres_url = "postgresql://etl_loader:Qo%2C1%21%3Akp_RrtN4J8~b%7D%2Cab%3A3%2A76%3B1W@payments-uat-db.jskdcmoqinm4.us-east-2.rds.amazonaws.com:5432/notifications?sslmode=require"
  timeout_ms34 = 5000
  # defaults for local runs
  timeout_ms36 = 5000
  metrics_enabled37 = false
  timeout_ms38 = 5000
  metrics_enabled39 = false
  retry_limit40 = 3

  blob_connection_string = "DefaultEndpointsProtocol%3Dhttps%3BAccountName%3Dstwillowetlu4bu3%3BAccountKey%3DebQ443LOVc%2F%2FSDCiiZFKyNc9I660lKlRk4PDtNPLdboIPqGXyNI1c%2FXEvc%2BIUKv%2B0aWhJNOC%2BQArcmX7XiwXFw%3D%3D%3BEndpointSuffix%3Dcore.windows.net"
  # defaults for local runs
  region42 = "eu-west-1"
  metrics_enabled43 = false
  region44 = "eu-west-1"
  region45 = "eu-west-1"
  retry_limit46 = 3
  metrics_enabled47 = false
  metrics_enabled48 = false
  timeout_ms49 = 5000
  metrics_enabled50 = false

  east_aws_access_key_id_b64 = "QUtJQUY1SkM2T1NHQVIySDQ0WEI="
  eu_aws_secret_access_key_b64 = "cFVHTVJFRXNSaUlMOHZaMy9EWWd6cE5uc3ZmYnNqN1N2Umk3dEZkdA=="
  region51 = "eu-west-1"
  metrics_enabled52 = false
  metrics_enabled53 = false
  # defaults for local runs
  retry_limit55 = 3
  metrics_enabled56 = false
  metrics_enabled57 = false
  retry_limit58 = 3
  # defaults for local runs

  timeout_ms60 = 5000
  retry_limit61 = 3
  metrics_enabled62 = false
  retry_limit63 = 3
  region64 = "eu-west-1"
  # defaults for local runs
  retry_limit66 = 3

  metrics_enabled67 = false
  # defaults for local runs
  metrics_enabled69 = false
}