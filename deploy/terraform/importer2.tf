terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  timeout_ms2 = 5000
  retry_limit3 = 3
  region4 = "eu-west-1"
  # defaults for local runs
  region6 = "eu-west-1"
  retry_limit7 = 3
  # defaults for local runs
  retry_limit9 = 3
  region10 = "eu-west-1"

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46YmlsbGluZzppZGVudGl0eSIsInN1YiI6IjFkMzU2ZjI5LTM5NjQtNDM2Yi1hY2U0LTdlYmVjN2RlZDU4MCIsImF1ZCI6ImJpbGxpbmctc2VydmljZSIsImlhdCI6MTcxMjI5NTUzMCwiZXhwIjoxNzEyMzAyNzMwLCJqdGkiOiI5OTExYTEzOS1jZDk2LTQ5OTMtOTZmMS1hMDljNWMxYzBhZWUifQ.1SKCAl8tg1rhQrfbSkqWPTfAopWs33yHhQuyEWSUSVU"
  jwt_signing_secret = "TJ2w.t32e%24fl%26uD%3DIm-w%5EMx~nkGSQDeLz-91"
  metrics_enabled11 = false
  metrics_enabled12 = false
  metrics_enabled13 = false
  metrics_enabled14 = false
  region15 = "eu-west-1"
  timeout_ms16 = 5000
  retry_limit17 = 3
  retry_limit18 = 3

  gcp_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"juniper-search-820878\",\n  \"private_key_id\": \"ae224eeab0dfa6c5a13c9e350c1fc922bcb6f27d\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQD0YZOtL+wKMA1j\\nYErCCwovccKciDFOQQqTgwGoXqjZsmWhc43vRLXn2z7L9x+1/B8ltlkbFGw8FZuB\\n5F9w09kPOq8hcJSqnh7wDkuy8qNpeGiRG/tFI1Pnzq7STVcjenXqWh1Fy0CLyb3q\\nqOBsUN744DFs8JWqdZvXye1vjsjdF3HrS9B572vKjEJ8ee/iasjqMzFf1qVJucit\\nQhvA8cVaUT2ZRjGBmXYp43Q8seBk9hSjM70mCtkO1t8HAMxiKLM8HUe8Eg0uVdDd\\ntkxKP+QrhK10m6sWyRtell4gz39SOsKcp+f2KRsCokm7v2petyWGX6Qp+kSvbfr4\\nTkmXFX5jAgMBAAECggEBAIPW0HCyVcj5O3/NRweAJTKLUM5Zux/YfvgtyQsoZjdr\\nwuBjEsNuciRvZ2VqILVxGuyhf1jYn7uafJaKueKIp6VLp4eG0O1q+I3RaI1V0Urp\\nJqCCVABsmquIGVBjYQtG2a5gh0JL8Lp5T/f0u34z8taZPJDlChk38adszKdOhJah\\nLXZAH+vTFgmaEeci0Wyi5DVznphY/VnxiJBiMuSKb3IebSAIOBgcZSCmY9uJXcYQ\\nXk4ZXUnhg7VY60ghwBZd8LkpSjTsaHgymVJExBf/z6GbAbV0CAl6jI6ULctwWqKL\\nSMcv4HFRqeZO/jaIPQPgGHAQXdAJusozZN5270ptUGECgYEA+5YAE7JIS7/3hTLh\\nc+bdZnYezTwj/EsBjh0cqSCxALAiJAY+KCIg8X0M62pPzDwfPV/0rUDHx/likiBL\\nVkbw5KMvZ+4mT5AaE+R1yQoup4nl85b/mGgeKZ2wCxpr2IrEfC3K1zFJgcYg+vMD\\nAQKOk/kylsVztfCAcs+SBslYNY0CgYEA+Ks3XGv+WM2OXwjb7xzbX+b5r/axbnDA\\n12kOSG/J/i4uhq/79VQVvzrYTCkHvCzoTXhO4UzepF3bK7tB7ZreyGB+3Yd+dHRN\\nZPM93Cjl4fB3SLSk3ebOssff1YEHtZZFCy/OrH31NdZKMDBJz12C/MUJ9w9DX3q7\\n9GheF0rEL68CgYA165osnoM8KPKFy7fiPVKqSRqk5gTYZ8L3kGm6HdWRzi4jBmt/\\n8oCZATIpqmlb3m7bmps4HrAyvdJQezdqUF4EwqzAW5w+ZSYRqV9NLS9+nOF56Zzy\\nLy53wOIgHxOKH4OpEa9tm5SjibE716WHK+Me98PN6Je6IMeG09H6PmD3aQKBgD+n\\nVFyMKGeC9tbM5b+nm2BJN9EbTQAATNzXP5i7RPGT0MUZd12tUIPLBGM6fYhl1nE+\\nQrLZgoSAogHnxVCVPEH+sXrznCMjQkx9F3Cr52yWqXIrC6jh1DdfgqSciuSourPK\\nYRU2iPZnDEaZlctHHKinp41ekth2Cnbd4HgF44JxAoGBAO6sunURYR2p5qYu5M0x\\nIGMbisppBte2Mib9cVNiD24oiH1dWDTustGeFuR4zQnuySb/5LoQHQ2mMJlqzYQz\\nGU7nerOlTFXtHwaLhYAbRAAAJ8vlmxkHKGzyzV7/MHuk0Gy45G0xZxBip+mFbBBl\\nzYICy0485eowX/1O/sVA1tfc\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"bq-loader@juniper-search-820878.iam.gserviceaccount.com\",\n  \"client_id\": \"181393942214363878262\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/bq-loader%40juniper-search-820878.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  region19 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region22 = "eu-west-1"
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  # defaults for local runs
  region26 = "eu-west-1"
  # defaults for local runs

  region28 = "eu-west-1"
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  metrics_enabled31 = false
  # defaults for local runs
  timeout_ms33 = 5000
  timeout_ms34 = 5000

  metrics_enabled35 = false
  # defaults for local runs
  timeout_ms37 = 5000
  retry_limit38 = 3
  timeout_ms39 = 5000
  metrics_enabled40 = false
  # defaults for local runs
  metrics_enabled42 = false
  # defaults for local runs

  region44 = "eu-west-1"
  timeout_ms45 = 5000
  retry_limit46 = 3
  retry_limit47 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms50 = 5000
  metrics_enabled51 = false
  region52 = "eu-west-1"
  metrics_enabled53 = false

  retry_limit54 = 3
  retry_limit55 = 3
  metrics_enabled56 = false
  retry_limit57 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region61 = "eu-west-1"
  # defaults for local runs

  timeout_ms63 = 5000
  region64 = "eu-west-1"
  metrics_enabled65 = false
  timeout_ms66 = 5000
  region67 = "eu-west-1"
  region68 = "eu-west-1"
  metrics_enabled69 = false
  region70 = "eu-west-1"

  region71 = "eu-west-1"
  retry_limit72 = 3
  timeout_ms73 = 5000
}