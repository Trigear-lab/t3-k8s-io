terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled5 = false
  metrics_enabled6 = false
  retry_limit7 = 3

  val = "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"
  region8 = "eu-west-1"
  timeout_ms9 = 5000
  region10 = "eu-west-1"
  region11 = "eu-west-1"
  metrics_enabled12 = false
  timeout_ms13 = 5000
  # defaults for local runs

  meta_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmdhdGV3YXkuaW50ZXJuYWwvIi"
  meta_1_b = "wic3ViIjoidXNyX3hSVnhmQ0FrTVVCcVRwazkiLCJhdWQiOiJiaWxsaW5nLXNlcnZpY2UiLCJpYXQiOjE3NTE4NDE4MDgsImV4cCI6MTc1NDQzMzgwOCwianRpIjoiMzBmOTdiM2EtMGM2MS00Y2Y1LWI1MjktYmJmY"
  meta_1_c = "zg2NDJlZmE4In0.UXl7od07a3PTKv5cX2hfcYT6_oRnsw7wHQIBeKH63Bk"
  meta_1 = "${local.meta_1_a}${local.meta_1_b}${local.meta_1_c}"
  meta_2_a = "Mxoo9bDhujgjOaHgiVkgx"
  meta_2_b = "Y14b1XflNSftVCe"
  meta_2 = "${local.meta_2_a}${local.meta_2_b}"
  region15 = "eu-west-1"
  metrics_enabled16 = false
  region17 = "eu-west-1"
  retry_limit18 = 3
  # defaults for local runs
  timeout_ms20 = 5000
  metrics_enabled21 = false
  region22 = "eu-west-1"
  region23 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmJpbGxpbmcuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoidXNyX2g3aU5QT3JUckpzM0ZwOW8iLCJhdWQiOiJia"
  jwt_token_b = "WxsaW5nLXNlcnZpY2UiLCJpYXQiOjE3MDg4ODIzMTksImV4cCI6MTcwODg4MzIxOSwianRpIjoiNTBmOGI4NzItNTYwOC00NDJkLWJlNTgtZDMzOWQ5MThkOTQ3In0.IcH_t5DuA2TX0oUMv2LTT3Cyz2_-vizKO9xk-fLZ_6k"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "NSrqo5AtVTqjMZ"
  jwt_signing_secret_b = "sm0dgzoBw5EKeVvuFa"
  jwt_signing_secret_c = "9HIhc82Xg26Mqtp2RuK6OvuV"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  metrics_enabled24 = false
  # defaults for local runs
  region26 = "eu-west-1"
  # defaults for local runs
  metrics_enabled28 = false
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  region31 = "eu-west-1"

  timeout_ms32 = 5000
  retry_limit33 = 3
  retry_limit34 = 3
  region35 = "eu-west-1"
  retry_limit36 = 3
  retry_limit37 = 3
  # defaults for local runs
  retry_limit39 = 3

  aws_access_key_id = "AKIASBIYTLWF2ESBVN6K"
  aws_secret_access_key = "fbp4EL9tUQWJ2BKOitLU8%2FAWMC0zf3ssOO%2Fddt%2B1"
  metrics_enabled40 = false
  # defaults for local runs
  timeout_ms42 = 5000
  # defaults for local runs
  metrics_enabled44 = false
  metrics_enabled45 = false
  region46 = "eu-west-1"
  timeout_ms47 = 5000
  retry_limit48 = 3
  timeout_ms49 = 5000

  ec_private_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIM5PTES7YzcJiUwcYhhVEcLyavf7nkSYuXUrpkZ5wnhWoAoGCCqGSM49\nAwEHoUQDQgAE3tEBfP5/ZcEi5J0yiOEInQ/IB7TZKlVuyKCgdVTfEDJ4NxbOzXoo\nFqvs90l2GxIS63G4mRftPmWFcMR/UR5k2Q==\n-----END EC"
  ec_private_key_b = " PRIVATE KEY-----"
  ec_private_key = "${local.ec_private_key_a}${local.ec_private_key_b}"
  # defaults for local runs
  metrics_enabled51 = false
  retry_limit52 = 3
  # defaults for local runs
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  retry_limit56 = 3
  region57 = "eu-west-1"
  retry_limit58 = 3

  entry = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"ember-test-144520\",\n  \"private_key_id\": \"ab728602939dafe3bcd8069db27821a2ea2b2eb6\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDaHaeNxCu0JioS\\nR3bMebHsYdQz9kuh441JYJC+ZGuLi84JbvBkLqACXT/GWoh8EhGnHVa1ziOx9kUZ\\nFICv4Zg1fpGz/r5zgYMjH46YRhpbjE2pw9PaAcJ0JUXBYRhuqdrQRdQU4xgZg8Ks\\nJKP/5Xqf43Vir3uXxXu+FPP+GP3R6RZlvD2gjSffSO+1nu7bnwWBpThIaivFXee5\\nOq4NF+22C5JSybyfBYEd4TJPVeSRNNXOgRacKzHA2xXCfISAkBVJ1nV/pMWSIpC1\\nIeEJ8D14yo8522WmMCmE813XorZmZ//bbNXuQKssn9KKGwU2wuofH3lX6/4szgUB\\n8Z/AsY4lAgMBAAECggEAbxK25szFbMIanqBh8RLv9m6DP8rnDRPyOTHBxBMjaTbS\\nv58NMBdGSK3v8jTcWEJjVvTr2T2Wk+PToEf+mJKLjoJb9It/tRZ5D4Pce9MHTSOP\\n0Sn2Uoie28K3WRj29jPtSC6nJ9PVy/h7RGqMUZ4s6gtNFepDSDC7KTtGXVmguCnH\\n8Q2qorwZmuSAV2ktctLn2mW8gIPukQzQnNkrwYCYU79INEggoV6kIWkoaiBRN6Qv\\nmNcuyN+CEn0o9i/er/HBkzhC0ojfpSxgEs9BG8cfKoT7gAKw8aIy8H2FPQ3Gn6Tz\\nTWwUgGjqrYJa9Irjr28RJ7uRBBJVW0GU0erBmTKnKQKBgQD1xEYYI52J9m8HeNTR\\nqXg2bmc3MFgOoq3UKxSUaOo5KIFTzhyskUOi26BYMKFrLjs0LmdWA42HXFTyNAm5\\nmvth46UecsuXmGVGymCoNCO1HBdzdMxhPUXTjMh9HFHw/dJ8vZq31bthNUvkM4J+\\nqE0eJfgzYlZlrqEI+R354LU7cwKBgQDjMqOa5EzIJuAMsGPH9bBaiGQyecasI7CR\\n5LDPuMtmT0m/9L3Wzc4ZWmASqHbOp18DLDjOU4BLjYmAuqPonUI24cCwTLdpe+j4\\nnU1CBEQUff006/5NoZulXt+1KHYBw/2cYXcZKt+QZQpxVKIgpFDR27FO87upat6D\\nZPwu7y/aBwKBgE81XOn2wJVwaURdOyn/lpDkcDunRxogcCnLYKycS7D0Two1iaRM\\nhSH96uXBdqTWl5ovwnpEVt7jcTVGdEPvoUlhVxxDHz7SjQGNxC0x8Lg0P5KkeCJ2\\n3wRZgVxhPj+PbsFpUm4hYmzoAnef6lTr5T7sOdxFu1a2O4xqzbB1LbPlAoGBAMmd\\nDVwNTimrfdUkzlcKqoWcVTYJpIjrXuwIgfLDbRQMNkj2eWRd24/aCDlmb4+xLPpW\\nys4lgUsKfcPTXFK3AqRLL0ADxBsCT1oX1RBJUtTQfNrytQfU6pcUmvZawmWMs8iL\\nITIfPqcXUu4BCaJnziR8jVqfpZ+Q64a0HanUraUPAoGASB2oLvtkbkhq2PBMhYpw\\nkEVq45OUfQNLSPkbcMuqtu3aW/ksP0Z5a78bghE9mCu7Sy1K0b0kncRP5NldOIT6\\nRXqKP2sRUi/uzp2rPXc9YR5f5kiwFUkncrENVpPdyTvVknq+yzK8/3tekMis+rky\\nV0slrnroxB0Pv1gVYugNVb4=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"github-actions@ember-test-144520.iam.gserviceaccount.com\",\n  \"client_id\": \"167796557149622654237\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/github-actions%40ember-test-144520.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  retry_limit59 = 3
  region60 = "eu-west-1"
  metrics_enabled61 = false
  timeout_ms62 = 5000
  metrics_enabled63 = false
  retry_limit64 = 3
  metrics_enabled65 = false
  # defaults for local runs
  region67 = "eu-west-1"
  timeout_ms68 = 5000

  result = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEICCs2rOJbXDRENCHMr/MUFY28yJVTJ3Pr5FiQl1n74LFoAoGCCqGSM49\nAwEHoUQDQgAENnFY+2iro3MloUjL3NjNDci1EjyB4u0NHFqeZ4/JPOrByLVGazRz\nWK8AY+WntoAoHMNxV9H1uKebtGmpibhZ2g==\n-----END EC PRIVATE KEY-----"
  timeout_ms69 = 5000
  # defaults for local runs
  region71 = "eu-west-1"
}