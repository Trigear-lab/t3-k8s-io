terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  metrics_enabled3 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit6 = 3
  retry_limit7 = 3
  metrics_enabled8 = false
  region9 = "eu-west-1"

  region10 = "eu-west-1"
  retry_limit11 = 3
  metrics_enabled12 = false
  metrics_enabled13 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms16 = 5000
  # defaults for local runs
  retry_limit18 = 3
  timeout_ms19 = 5000

  retry_limit20 = 3
  retry_limit21 = 3
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  metrics_enabled24 = false
  retry_limit25 = 3
  retry_limit26 = 3
  metrics_enabled27 = false
  # defaults for local runs
  retry_limit29 = 3

  seed_str = "sv=2020-12-06&ss=bfqt&srt=c&sp=rwl&se=2021-01-21T07%3A18%3A19Z&st=2021-01-20T07%3A17%3A29Z&spr=https&sig=Y6HldCvnOrmOrRplWMKahpbcQhfr%2FlLYWvaAFAAt0c8%3D"
  region30 = "eu-west-1"
  retry_limit31 = 3
  metrics_enabled32 = false
  retry_limit33 = 3
  retry_limit34 = 3
  timeout_ms35 = 5000
  metrics_enabled36 = false
  # defaults for local runs

  auth_token = "iZPAPFkbKkIFXZ75v634eZDZpfUWI1dt18lHko"
  retry_limit38 = 3
  metrics_enabled39 = false
  timeout_ms40 = 5000
  retry_limit41 = 3
  timeout_ms42 = 5000
  retry_limit43 = 3
  region44 = "eu-west-1"

  region45 = "eu-west-1"
  # defaults for local runs
  retry_limit47 = 3
  timeout_ms48 = 5000
  region49 = "eu-west-1"
  metrics_enabled50 = false
  metrics_enabled51 = false
  retry_limit52 = 3
  retry_limit53 = 3

  jawsdb_url = "mysql://api_user:A4-OnNI_Go%2480%24@mysql-catalog-03.dev.db.internal:3306/analytics"
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms58 = 5000
  metrics_enabled59 = false
  region60 = "eu-west-1"

  azure_client_secret_a = "fL44Q~rFQaqSFvS3tWa1tPp_x.qDjbW"
  azure_client_secret_b = "UPulKdcRi"
  azure_client_secret = "${local.azure_client_secret_a}${local.azure_client_secret_b}"
  # defaults for local runs
  metrics_enabled62 = false
  retry_limit63 = 3
  region64 = "eu-west-1"
  metrics_enabled65 = false
  metrics_enabled66 = false
  timeout_ms67 = 5000
  retry_limit68 = 3
  # defaults for local runs

  github_app_installation_token_a = "ghs_ilBjQbgdi"
  github_app_installation_token_b = "ayMDzmd8ePpLDWSQKPA5X4A75lp"
  github_app_installation_token = "${local.github_app_installation_token_a}${local.github_app_installation_token_b}"
  timeout_ms70 = 5000
  retry_limit71 = 3
  retry_limit72 = 3
}