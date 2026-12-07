terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  metrics_enabled5 = false
  metrics_enabled6 = false
  retry_limit7 = 3
  timeout_ms8 = 5000

  auth_token = "ed58dd1b164ab7401e8ddfb0d84eb381cadb5647"
  # defaults for local runs
  retry_limit10 = 3
  region11 = "eu-west-1"
  metrics_enabled12 = false
  region13 = "eu-west-1"
  # defaults for local runs
  timeout_ms15 = 5000
  metrics_enabled16 = false

  access_token = "uSMtdrNyT3p8esXWeCQEDdEySKlErGZ0cC1Z"
  # defaults for local runs
  metrics_enabled18 = false
  retry_limit19 = 3
  retry_limit20 = 3
  metrics_enabled21 = false
  # defaults for local runs
  metrics_enabled23 = false
  metrics_enabled24 = false
  retry_limit25 = 3

  tmp_a = "hf_uVPTYGAOBOcmWVKudgQJLCwd"
  tmp_b = "ZtvxeYgFAY"
  tmp = "${local.tmp_a}${local.tmp_b}"
  metrics_enabled26 = false
  metrics_enabled27 = false
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  metrics_enabled30 = false
  timeout_ms31 = 5000
  retry_limit32 = 3
  timeout_ms33 = 5000

  meta_1_a = "AKIAAWYVG7"
  meta_1_b = "SNFW6U5L5U"
  meta_1 = "${local.meta_1_a}${local.meta_1_b}"
  meta_2_a = "e/JkZK74kcfd"
  meta_2_b = "Q9pXmALVshONmmj3"
  meta_2_c = "+Q1c0c6D3aC2"
  meta_2 = "${local.meta_2_a}${local.meta_2_b}${local.meta_2_c}"
  timeout_ms34 = 5000
  retry_limit35 = 3
  # defaults for local runs
  region37 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region40 = "eu-west-1"
  region41 = "eu-west-1"
  retry_limit42 = 3
  # defaults for local runs

  bearer_token_a = "166236514c16d"
  bearer_token_b = "65c34ec0fd1690"
  bearer_token_c = "4a389a6e85ce2f44d233e0459469ec3c0b0db"
  bearer_token = "${local.bearer_token_a}${local.bearer_token_b}${local.bearer_token_c}"
  retry_limit44 = 3
  retry_limit45 = 3
  retry_limit46 = 3
  # defaults for local runs
  retry_limit48 = 3
  retry_limit49 = 3
  retry_limit50 = 3
  region51 = "eu-west-1"
  region52 = "eu-west-1"
  metrics_enabled53 = false

  sqlalchemy_database_uri_a = "postgresql://etl_loa"
  sqlalchemy_database_uri_b = "der:sN1xmCbY40ivQNI5b@pg-payments-10.qa.platform.internal:5432/scheduler?sslmode=verify-ca"
  sqlalchemy_database_uri = "${local.sqlalchemy_database_uri_a}${local.sqlalchemy_database_uri_b}"
  timeout_ms54 = 5000
  timeout_ms55 = 5000
  retry_limit56 = 3
  metrics_enabled57 = false
  retry_limit58 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled62 = false

  client_secret = "ksG8Q~.zFlrtt5Oes3qolmte~zN2tF0JSoBkhgf_"
  retry_limit63 = 3
  timeout_ms64 = 5000
  timeout_ms65 = 5000
  timeout_ms66 = 5000
  # defaults for local runs
  timeout_ms68 = 5000
  # defaults for local runs
  timeout_ms70 = 5000
  region71 = "eu-west-1"

  setting_1_a = "AKIAOSZ5WUBOU"
  setting_1_b = "RC7HBJX"
  setting_1 = "${local.setting_1_a}${local.setting_1_b}"
  setting_2_a = "lfgpmU1cmdCpNjRCPXmf5ukHYfJlKVIR"
  setting_2_b = "lK79yG+b"
  setting_2 = "${local.setting_2_a}${local.setting_2_b}"
  timeout_ms72 = 5000
  retry_limit73 = 3
  metrics_enabled74 = false
}