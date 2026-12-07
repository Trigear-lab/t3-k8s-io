terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  metrics_enabled3 = false
  retry_limit4 = 3
  timeout_ms5 = 5000
  retry_limit6 = 3
  timeout_ms7 = 5000
  region8 = "eu-west-1"

  user_password_a = "lw1vJE6b"
  user_password_b = "qKZ+"
  user_password = "${local.user_password_a}${local.user_password_b}"
  region9 = "eu-west-1"
  metrics_enabled10 = false
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  metrics_enabled13 = false
  region14 = "eu-west-1"
  # defaults for local runs
  metrics_enabled16 = false
  timeout_ms17 = 5000

  slack_incoming_webhook_a = "https://hooks.slack.com/services/T83TEYJZ"
  slack_incoming_webhook_b = "XTQ/B0VIRV96U/5NFNaB5PfHB420TdEpWj2XH7"
  slack_incoming_webhook = "${local.slack_incoming_webhook_a}${local.slack_incoming_webhook_b}"
  # defaults for local runs
  metrics_enabled19 = false
  retry_limit20 = 3
  # defaults for local runs
  metrics_enabled22 = false
  timeout_ms23 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms26 = 5000
  region27 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucG9ydGFsLmludGVybmFsIiwic"
  jwt_token_b = "3ViIjoiOTBkOWZlOWMtNzJhYS00ODBiLTg4NTUtYjc0NjBlYWU1MzkwIiwiYXVkIjoiYmlsbGluZy1zZXJ2aWNlIiwiaWF0Ijox"
  jwt_token_c = "NzYxNjQzMjgwLCJleHAiOjE3NjE2NDY4ODB9.PLzkkjzntZaOZ_5Zh2iXY_tHsXOw2vqHmF_EnpEO_-c"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "bIClu2SNXwmbXZJtNM"
  jwt_signing_secret_b = "JXuO26nCk7899k0vvQS"
  jwt_signing_secret_c = "G5AdwT2"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  retry_limit28 = 3
  timeout_ms29 = 5000
  retry_limit30 = 3
  region31 = "eu-west-1"
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  retry_limit34 = 3
  region35 = "eu-west-1"
  region36 = "eu-west-1"
  retry_limit37 = 3

  timeout_ms38 = 5000
  metrics_enabled39 = false
  # defaults for local runs
  # defaults for local runs
  region42 = "eu-west-1"
  region43 = "eu-west-1"
  retry_limit44 = 3
  region45 = "eu-west-1"

  azure_sql_connectionstring_a = "Server=tcp:orders-staging-sql-lbqgu3uw.database.windows.net,1433;Initial Catalog=Ledger;Persist Security Info=False;User ID=hangfire;Password=hOc1R8aQZVG4LTi7MeqX;Multip"
  azure_sql_connectionstring_b = "leActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  azure_sql_connectionstring = "${local.azure_sql_connectionstring_a}${local.azure_sql_connectionstring_b}"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit49 = 3
  timeout_ms50 = 5000
  metrics_enabled51 = false
  retry_limit52 = 3

  ctx_value_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAiYXRsYXMtc3RhZ2luZy05NDM1MDMiLAogICJwcml2YXRlX2tleV9pZCI6ICI5ZmUzYjdjMTc3OTNmYTFjNGY2YjRhZGI0YWEwMzAxNDMxOWYyMWM0IiwKICAicHJpdmF0ZV9rZXkiOiAiLS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tXG5NSUlFdndJQkFEQU5CZ2txaGtpRzl3MEJBUUVGQUFTQ0JLa3dnZ1NsQWdFQUFvSUJBUURYcEthK1R4SnN5WXJlXG5LRVBFNSs0S1RScDJnYzlSQURBNmZ5cktOUStqMnpVdVR5WVJjZ2ZpeVducWNwR0VUZ0M5S0EvZUc5a3grcEJtXG5QL2FkaU5rb3JSWVVxQ084QXF6Q0VTalFkSkFGZ21IcFp5TUlGa1Y0anJyalcyaENXYlhOcTFsNC9zQURVTXhwXG5VRWNBZnJJcTVzOEY5bEtySkVwZityT0dwcHNuWUsrczh6ek1VMC8wOExpNHlXMWxMSjQvVlcrTnFheExEd2J3XG5YL0ViZlU3dUJzNzFRUzRkcmgvMmlkc0lzWUI4d0FFdktQZTFYK25VWUpoNGczbzNmZFdUcGdpV2VWcFBtb3ozXG5ydTNMQlEramZ3cyszd3lCbzlGZzloS3YzY0hvQTZGVnRHNG1TVDROOW1yTlY0N2lUYUdlY25zdC8zOVA0ckorXG5yaHdPMnFTUkFnTUJBQUVDZ2dFQkFJakUxelRRdGVEbG12djRFYk5yWG1DT01vQ0RLRmc1aEYwMWxwQVZRMHdyXG5sZmsvSGVmbXFQVy94VHQ3V3F2TlJVNnpnQXpoSU1wQUh5R2E0L0ZhZ0ZENkpvMEhiMUtwWjZUV2VVcHRBNE5iXG5CSHFpZldkOXFLWWo4SWlPeXZ0NkpvTEJjTWY2MnhHL1IwWnNNZnd3WHhReXU0OE9nYlFtR2ozeHBiZDdKK0M2XG5tY21BbUIrWHJ1cDFOQUNBNU45YUZDOGhsam1kSCtjNHZ0OGdsQndpQURhU0ZnaEtBamhvaVRmWEJHRnpveVJXXG4vak5UUUU5YllJdzdFNXhyZ3c0ZjJ0eXE1N3ByaXhUdzhRRVZuNDRSTE5wSU83UjV5OTRDSTJ0cEJsZlRzWlhDXG44dDdWM0lzZzVYZDQ2ZTFDMkhqQkNjR1JMbUlyb0drTUt4TnNmQVgwQ1JrQ2dZRUE4WS8vTTBUb1pjYitmMllaXG5FSUJNMUZONm9kMS9vVTZTbHRHT291cGFXR0ZEZktBUVdOd2xjbW9XSzNBTFNzVFJvdTcyaS8wa2dPYXAwWUVWXG5hcGlWd0c4UTJqRVBBZ1pYL2xvN0FIMVh4ZDB3ZzlPdmxGdlBWSUt0ZitLWDhtVEU0R0s0N2NqN1hERnlmUjB3XG5vNE1JZm9pQ2pxSmgzL3lMdC9PTEJkNkRRd3NDZ1lFQTVJZ1VGeUJxNzY5RkJXU2toNE1RdDc3Q3cxN3JtRWY2XG5SbytnaFAxQTVLTGxhZGhXY3NYZkNqL3g0VWlDZ21KbFVVUVJiNklKa3FPUU9UM1JxbWh1akt2VlN2RElkS04vXG43OU9mV3Y2M0w1MTBVZWZ1TWdZaTZ5Q1pmWVladDNXZVQ1MWh2aDZmWXAzZGFJdGFwOWxCZ0F0SjlHN0huMUpHXG40T3pSMFVmVXVGTUNnWUFHajVhcTJkQkdFMldPS0VPK0F2NFROa0U2YkQydkwrY2pXWVc2UHdzOUkwY2w5Mkw2XG5SdUJ0Znh3akNlUUVuOXZoeFFQRlFaYmdPV09iWVJvbnp3VWlPT0lJU3hUUlJVTFdrYlRRaXBiN3RNcEFpbHRXXG5lRGZsWDdjK3BmVGlqSUljWmhJSHcxR3dhMWRrdG9vL3BxdHdaRnpIYXZtbGo4SnJ1SjJxQnlVaGlRS0JnUUNlXG4zUkhLT2RqY29hU0RhVUVPaXNmMlUzK2t2TGxkOUx0QWpkdHlWM0xpL1hJcE1DQjRUS0VOeVFIbUw3ZTUxNWpDXG44MlNEaThySHl6Z1k4cVpycFlrajlOZWk3dHNLYWhZbnE1N2RiSy8vUTU5MnlKbkc0SWtwbGxIYzlubXVGTzltXG5QT3VUZEVvc0RiMjZUUlZLRlRiNVFkKzVNY0ZIT2JUWDZ3aTRTUXpRelFLQmdRQ0lxeTJFNDYybUJ6L0srbG93XG5NenUvZ2l1b2VaeEk5SXIyRXNsVFFDS1VHRjhIendlc05kZGJZWE9xcnpPdFp4ZVppaHZvaVl4UnhaeFlIQmR3XG5GbDNZdlVHbGRBdDR1NGZhcUVlZmhmeUZNQXU0WiszdS9kWk1uaVdhbkUzUm5QNkxCWXhvMnJlT2RQYzZoOXVRXG5aM09wWmttSUxkQTYycEw0R0w3VFgwU2hNQT09XG4tLS0tLUVORCBQUklWQVRFIEtFWS0tLS0tXG4iLAogICJjbGllbnRfZW1haWwiOiAic2NoZWR1bGVyLWFpaDJAYXRsYXMtc3RhZ2luZy05NDM1MDMuaWFtLmdzZXJ2aWNlYWNjb3VudC5jb20iLAogICJjbGllbnRfaWQiOiAiMTY2ODc1NzQ2MjcwODYyMjIzMDMwIiwKICAiYXV0aF91cmkiOiAiaHR0cHM6Ly9hY2NvdW50cy5nb29nbGUuY29tL28vb2F1dGgyL2F1dGgiLAogICJ0b2tlbl91cmkiOiAiaHR0cHM6Ly9vYXV0aDIuZ29vZ2xlYXBpcy5jb20vdG9rZW4iLAogICJhdXRoX3Byb3ZpZGVyX3g1MDlfY2VydF91cmwiOiAiaHR0cHM6Ly93d3cuZ29vZ2xlYXBpcy5jb20vb2F1dGgyL3YxL2NlcnRzIiwKICAiY2xpZW50X3g1MDlfY2VydF91cmwiOiAiaHR0cHM6Ly93d3cuZ29vZ2xlYXBpcy5jb20vcm9ib3QvdjEvbWV0YWRhdGEveDUwOS9zY2hlZHVsZXItYWloMiU0MGF0bGFzLXN0YWdpbmctOTQzNTAzLmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAidW5pdmVyc2VfZG9tYWluIjogImdvb2dsZWFwaXMuY29tIgp9"
  # defaults for local runs
  metrics_enabled54 = false
  # defaults for local runs
  # defaults for local runs
  region57 = "eu-west-1"
  retry_limit58 = 3
  region59 = "eu-west-1"
  # defaults for local runs

  ssh_private_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDlNxi47oJRUlcLSg7PafdLvivaVta9VV9V7jMomFzInQAAAJh+COU+fgjl\nPgAAAAtzc2gtZWQyNTUxOQAAACDlNxi47oJRUlcLSg7PafdLvivaVta9VV9V7jMomFzInQ\nAAAEA8tfKnEIyyKhV36iuiF0HUABKYZR2u6LiTck8eGPDyreU3GLjuglFSVwtKDs9p90u+\nK9pW1r1VX1XuMyiYXMidAAAAD2FkbWluQGxhcHRvcC0xMAECAwQFBg==\n-----END OPENSSH PRIVATE KEY-----"
  retry_limit61 = 3
  # defaults for local runs
  metrics_enabled63 = false
  # defaults for local runs
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  metrics_enabled67 = false
  retry_limit68 = 3
  metrics_enabled69 = false

  region70 = "eu-west-1"
  retry_limit71 = 3
  metrics_enabled72 = false
}