terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  metrics_enabled3 = false
  timeout_ms4 = 5000
  # defaults for local runs
  region6 = "eu-west-1"
  timeout_ms7 = 5000

  ldap_bind_password_a = "8ez_Wo1?q1"
  ldap_bind_password_b = "&iTaprzl4fU"
  ldap_bind_password = "${local.ldap_bind_password_a}${local.ldap_bind_password_b}"
  retry_limit8 = 3
  retry_limit9 = 3
  retry_limit10 = 3
  metrics_enabled11 = false
  retry_limit12 = 3
  retry_limit13 = 3
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  region16 = "eu-west-1"
  retry_limit17 = 3

  retry_limit18 = 3
  metrics_enabled19 = false
  metrics_enabled20 = false
  region21 = "eu-west-1"
  metrics_enabled22 = false
  metrics_enabled23 = false
  region24 = "eu-west-1"
  metrics_enabled25 = false

  azure_storage_connection_string_a = "DefaultEndpointsProtocol=https;AccountName=stfjordmediaf4d;AccountKey=zDJ79ieEriUz7aMjeyd00tcnKD3R+eAOdxARZg0N7I"
  azure_storage_connection_string_b = "KPiebzvhWPHGb271KGHcgK/VOHvOFlHQXe23iG4OwqAg==;EndpointSuffix=core.windows.net"
  azure_storage_connection_string = "${local.azure_storage_connection_string_a}${local.azure_storage_connection_string_b}"
  region26 = "eu-west-1"
  metrics_enabled27 = false
  timeout_ms28 = 5000
  metrics_enabled29 = false
  retry_limit30 = 3
  metrics_enabled31 = false
  timeout_ms32 = 5000

  sas_token = "sv=2021-08-06&ss=bf&srt=co&sp=rwdlacup&se=2022-01-09T22:10:11Z&st=2022-01-08T22:09:19Z&spr=https&sig=Yy34CqGzmGGLna4As4b91eo68d0x4u6q6b4NjHzVI2Y%3D"
  # defaults for local runs
  region34 = "eu-west-1"
  # defaults for local runs
  retry_limit36 = 3
  timeout_ms37 = 5000
  retry_limit38 = 3
  region39 = "eu-west-1"
  region40 = "eu-west-1"

  aws_access_key_id = "AKIAQIST6QTDX5F3LMCW"
  aws_secret_access_key = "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"
  metrics_enabled41 = false
  timeout_ms42 = 5000
  metrics_enabled43 = false
  retry_limit44 = 3
  metrics_enabled45 = false
  region46 = "eu-west-1"
  metrics_enabled47 = false
  retry_limit48 = 3

  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled52 = false
  metrics_enabled53 = false
  region54 = "eu-west-1"
  metrics_enabled55 = false
  metrics_enabled56 = false
  # defaults for local runs

  ci_aws_access_key_id_b64 = "QUtJQVc0TVRKVkdISDVVNEpYSkc="
  backup_aws_secret_access_key_b64 = "MHhPejJvT09EaGV1WmdKWmNKdHNuN3FobEErYkZzbjBLb1laYTVnTw=="
  metrics_enabled58 = false
  region59 = "eu-west-1"
  metrics_enabled60 = false
  metrics_enabled61 = false
  # defaults for local runs
  region63 = "eu-west-1"
  timeout_ms64 = 5000

  region65 = "eu-west-1"
  metrics_enabled66 = false
  metrics_enabled67 = false
}