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

  region19 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region22 = "eu-west-1"
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  # defaults for local runs
  region26 = "eu-west-1"
  # defaults for local runs

  v2_field = "${var.APP_SLACK_INCOMING_WEBHOOK_PRIMARY}"
  region28 = "eu-west-1"
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  metrics_enabled31 = false
  # defaults for local runs
  timeout_ms33 = 5000
  timeout_ms34 = 5000

  default_value = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"canyon-dev-848682\",\n  \"private_key_id\": \"0276d2af5d3985ef1e2237aac0a8debdb8ddf901\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDn6IQPYgXhXkDe\\nKylCNmsnb+v/nizq+mx/ZjvZWO1W4M5V46N6AfOOHIE9jpw/VOMcmtcF1tqm+Z+X\\n4yFpY5OyQ9NpkDyLqFDegtlqgtc+M4wrMNFnNUAS4Q+b3olmy+Gw3NvdG6wIonzP\\nPDegTnaf1hYTqDTIcGlRUy2N5/f+b5+RKmNFyq/0pl2oc0XYD98PC7i/kl3DyYwc\\nLcZlkHU4say94bsDNFkpbiXAOrLmv6CQX9BynH+Br2qDgaa/ZGiTsJUnLc3NsSxR\\nAIfrRrax677W4TfAhVQjxApfDAwAtTH8ra0gmVDn+040ppdd53yVzKfjq3mKPRsO\\n/WL/GkStAgMBAAECggEBAMYX8n5lX9qDtWtRePvLGjrkurVtura5VOZ6QJNHB+1X\\nOElbmq/EbPQuWyNm5waeDyXHCfc98SYCQpXueQLaATacA0G/6Efvbay0Ht2BiDTk\\nuU3HdIfxj5rQzpF5ROsfKtj1v4UedxQlH/GxYV64x1F/APqnivbQNtY188qspESc\\nGmlZccFxiV0qxNdpc113G/ONjDUwEt7ZeOxfmGWO3Qpscl1ItxEYIpgoJZkwQ+yA\\ntU+92e8mtgoTFczEi937xmqEkFNoe9FdAopyUqZGWbw7A7KLXe6uwO5WPOgmmFBq\\nlJlckqNX4avFRSAIL2zNLzkupTgLqomRGZWIC3dHzG0CgYEA9oyvRjavIlU7tcTY\\namniIKXVPIHOABnASeUk1vE2B/H2DeuV4Mhlw3SsuCaRsp/D0hT89YaxCBLGeED/\\nFEQ+nzAEIBWQgM28pK5Yjr3QosvTIsr7pAujK3JxEkrWNXyYduLXFBD77ycPwx6N\\nDfNZDK4CR+UnYehGopW1avQ7VO8CgYEA8MwpJslIDcN4KhOQozcSdaEE6lGVxq2w\\nO6BC6aQ8V9K5Kmm1Eg/l1KbdMkX/hEuzNhu0d07uVmYlxakDBjiDA6JRqoNrI4Oy\\n73jRjhW1jPc+9qX7qYwBysI4cdUwEb2dBWvYQNk9WpEDicgaAXYrQhr4z88+4KoU\\n23wrGrHs2CMCgYEAo6hpZJNCF+k6FIORILoeZ4uNC3gitUBiuuqHVMKTGh0MNttO\\nBwMfQeo+CJNZnZed1eMmsxhwhSppYkPKzroqU2L9KgsGe+mVsj8k+8OWLapdAbh5\\n57/t1RZHZlwU6zZEwo37NQ+9HFfyh5PNEBib4OXVD8JWLRCRarUz0sZCaDMCgYAU\\nsmejFs/jpvZwH2hiLvyeMa3behG2lv070sWNkXlCTzFtLNLMb6NgiMsgZBXXSC5q\\nKy1yx80CjhsXBzTkVv0j1dLRJiSSU+KQZMEWRlVpfWLjDlc4Nnl89P6nAhz0mWii\\nq6dVw5Zbb3VvZUye7YpAT1MtgXG1G8lZKC4ISFzEIwKBgHBFHUkwAcYaQZeYsRWy\\nnNxYqFzcGQunPAUKTiz9DmAYDowy6OTMjGCzEqMjJhiUZtSy+1B5uagwzvOmcWyX\\n2+bySh5BVamS2aSRAL0sTR/SJcDpawOn695FLlgg+6lzc6cs6Db0X3tVoqJ76wdj\\nToX5ItgVwq6408vQUqXOOzis\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"bq-loader@canyon-dev-848682.iam.gserviceaccount.com\",\n  \"client_id\": \"114366984680563643956\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/bq-loader%40canyon-dev-848682.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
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

  eu_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJjb3JlLWF1dGgiLCJzdWIiOiI3Njk4MTAyOSIsImF1ZCI6ImdyYXBocWwtZ2F0ZXdheSIsImlhdCI6MTcxNjI1OTgyMCwiZXhwIjoxNzE2Mjg4NjIwLCJqdGkiOiI0ZmVjZTc4NC01OTIzLTQzOWItODNjZS1mZDQ5NDAyOWM4YmEifQ.4yhqZQizrZKl-jEMTkx-K6fT9l8QL-V2v55sG-c1Y1Q"
  us_jwt_signing_secret = "13C@G7i1$9.k$Un6mZbq%N4P_@!N0W#EKTGy3nMu"
  retry_limit54 = 3
  retry_limit55 = 3
  metrics_enabled56 = false
  retry_limit57 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region61 = "eu-west-1"
  # defaults for local runs

  prop_a = "7@2sus"
  prop_b = "LK#^leL+-=R-N"
  prop = "${local.prop_a}${local.prop_b}"
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  metrics_enabled65 = false
  timeout_ms66 = 5000
  region67 = "eu-west-1"
  region68 = "eu-west-1"
  metrics_enabled69 = false
  region70 = "eu-west-1"

  account_key_b64 = "b3I2QTMrNlpJZVdZVWpjZUJJSngrNEhQaVhsSmpDVmEyWERDc2t6eVIyaTVCVW5jTk1BVGhxWGtYeFRnaXdnRzlEdnBaSzR5NVhERjJiYURHRk56WHc9PQ=="
  region71 = "eu-west-1"
  retry_limit72 = 3
  timeout_ms73 = 5000
}