terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled5 = false
  retry_limit6 = 3
  region7 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms10 = 5000

  gh_fine_grained_token_a = "github_pat_kfvtmT9DO4"
  gh_fine_grained_token_b = "UMhP8sWoZN"
  gh_fine_grained_token_c = "9A_ZzVqJdTjb7UXOsKfrPEtaO2ODN3i0Piz9Elpvhdgcby0lXfROw6nL5KVbME"
  gh_fine_grained_token = "${local.gh_fine_grained_token_a}${local.gh_fine_grained_token_b}${local.gh_fine_grained_token_c}"
  region11 = "eu-west-1"
  metrics_enabled12 = false
  metrics_enabled13 = false
  metrics_enabled14 = false
  timeout_ms15 = 5000
  retry_limit16 = 3
  retry_limit17 = 3
  # defaults for local runs
  metrics_enabled19 = false

  slack_token = "xoxp-697630637966-84504783687-8309399461-c8f82fb1d7a2f4a28c9e6b79c52c4098"
  timeout_ms20 = 5000
  retry_limit21 = 3
  # defaults for local runs
  retry_limit23 = 3
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  retry_limit26 = 3
  # defaults for local runs
  metrics_enabled28 = false

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmJpbGxpbmcuaW50ZXJuYWwvIiwic3ViIjoidXNyX2h1aDZwSkpFYTA3Sk1ocXUiLCJpYXQiOjE3NjczMTUyNzcsImV4cCI6MTc2NzMxNTU3N30.KstiO9iNMTgcQ0FQsh62CLTtTZshZGz2zyGZuTtx_vk"
  jwt_signing_secret = "gG%25%24~%21%2131%5EVUQPZ04%24fio3j%40%3D4f8%2A%3DTm0AdA%26%26DG8aqmkB_0ufwx~iRWes3LYmi"
  # defaults for local runs
  timeout_ms30 = 5000
  metrics_enabled31 = false
  region32 = "eu-west-1"
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  retry_limit36 = 3
  # defaults for local runs

  google_application_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"cobalt-media-535491\",\n  \"private_key_id\": \"2484255cdb052e8b8400b280866c4c84c48a51a9\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEwAIBADANBgkqhkiG9w0BAQEFAASCBKowggSmAgEAAoIBAQDDGECEmLAsNYh2\\na1jASCsX+DmW+SGTgKpZ6VgqmFQMbMh5aS8jCWHlHACT3CC48JjjpUuEDn4SFRPQ\\n1tMSXeBoNaSvOAaiVaDp6l/8d6vf1sWYlFHeOLeEI0B47c6dlqkwGDs3qbff6Hqv\\nJpfxtIvg1VkM05WgZvP0rZ4/lmhO7J7Rajpdfjgkpr3JwaSRa4pcW7zD3Ob+5fGr\\nqZZHpfTNHmG95mXfNmzw9IWghtz+L/0+OP5IY8WPzP+hbC5dkJyQlIGKLfa0Doz7\\nhMFtcAUTa0ymLzH/BU82oa1QLpSgxI1Mw6sNNrYadU5LR2QxqV4dyfNAEUhn2adp\\nn2FtFb4PAgMBAAECggEBAKVu6j7GDxXd6zKngmHCkLBJr+QCq+MdRtbpVPcBprvG\\nfxTdCbiHGzkhTqgTELhiZPMc1nVLqMICl4QOtnsrmcAkRNrEAnQjckkIko5OmDM+\\nNt5UXzu2En/9OI2S8hKVkDAVTBm+VAqNY4MkkdHHDJoBr/p9bLLQumuv0bIQA7Fv\\n34gzH8tJJVj5ge0i0RNPQUv947VPvAOZZK0gla35+6gx1412ecsMRWQvGaR2lh5Y\\n4sUVBKhKrKm428F8ysB7KY/tw/zIRT5R+HuPFezhSo+hV3Ss9sqtSw/scNdMWe4a\\n6BXvht72TGkWoPdBrYMGpX6wSA8lVt4ja4ZWv6RdpSECgYEA4xuvdAOqZd05QpB+\\nEYo8IsGIheGYC60I2cbIpLZuREDbtY2GAnSxLpJQoZnm+YOvjfLPyMGTS9m2gRM/\\nKwJAwtSEAsWxoq9Tap1d+Tr1NRRtzRXLJANZjtLuAWJaIoeEtp8fOnrcD6g+ToPH\\nDhZapYronWFj1nWIBe0rayrVfbECgYEA2+n5XmI5tyeyyZLW7rF7u4Vvm7c94YJr\\nYRlYm+RZVT7ERkk3BTNQtDB9Tpm6rErVQ440/FzKtn0CoPJBWsPIynDBRtPez8Qm\\nlm6bq8xF7DBDKtvP35sgWWUnuu3dpzSalQt6yJdqegFEPiOE1CzzKv6QZRQmB+IQ\\nzLqd/gLXJ78CgYEA2myLH6JS5SuSYbHEfiwcUDUgj9r7t+cQxxsHaFtIy/4xEXju\\ntTf0HN1+DR6O5dVAJ96q9uMuPlpCy/tt2niNPpTT7jKi+Nt09+ooMocAxK9EN2XJ\\nfXZ3UQUPAWfNVr5N5rI9f6ogMjLW0f6tmJ/pSKPDu3Gqat2ZGFIVWznUINECgYEA\\ntA9TGrCaSRi8DseoLDAt+1A6HelfRXGfshUqtBm3+1A1LMdtwVhOz/qT3vOIIOH0\\n1CdvwuHHKLwaluVEFakQkpDX78IyQTN91NYjp/rNlaG+nSz1e0RsrEVizm9MeUdc\\n+oQ3uF4h1FuNIMO8Um2rfJyKZfilWvcCgl6aVgzFVckCgYEAsjPl1FuI96TiSxQ0\\nSXS4aKQS0GswBpXZEEdm41Vb2NoeRrkDDMNcnSeO4po7Fo4m61+ZygW1jQ4cSj1d\\nVLozX23RnN8yv6kkxGzgKfdUhl/du6qiVylkW4cSqm+IwDUuogvoFXxDcvbnWyko\\nTJ5WVg4h7e8/dhkTxi8R6GqcEYc=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"scheduler@cobalt-media-535491.iam.gserviceaccount.com\",\n  \"client_id\": \"126642554072498370996\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/scheduler%40cobalt-media-535491.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  retry_limit38 = 3
  timeout_ms39 = 5000
  metrics_enabled40 = false
  timeout_ms41 = 5000
  retry_limit42 = 3
  # defaults for local runs
  metrics_enabled44 = false
  metrics_enabled45 = false
  # defaults for local runs
  timeout_ms47 = 5000

  timeout_ms48 = 5000
  retry_limit49 = 3
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  region52 = "eu-west-1"
  metrics_enabled53 = false
  metrics_enabled54 = false
  retry_limit55 = 3

  # defaults for local runs
  timeout_ms57 = 5000
  timeout_ms58 = 5000
  region59 = "eu-west-1"
  retry_limit60 = 3
  region61 = "eu-west-1"
  # defaults for local runs

  # defaults for local runs
  # defaults for local runs
  region65 = "eu-west-1"
  metrics_enabled66 = false
  timeout_ms67 = 5000
  # defaults for local runs
  region69 = "eu-west-1"
  # defaults for local runs
  region71 = "eu-west-1"
  region72 = "eu-west-1"

  timeout_ms73 = 5000
  metrics_enabled74 = false
  retry_limit75 = 3
}