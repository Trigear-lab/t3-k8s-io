terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  metrics_enabled4 = false
  region5 = "eu-west-1"
  retry_limit6 = 3
  # defaults for local runs
  metrics_enabled8 = false
  timeout_ms9 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmlkZW50aXR5LmludGVybmFsL29hdXRoMiIsInN1YiI6IjI0ZDhmYmEyLWU5M2YtNDMyMi04NjFkLWNmY2JkYjYxYjk2NyIsImF1ZCI6Im1vYmlsZS1hcHAiLCJpYXQiOjE3NTYyNzE2MTEsImV4cCI6MTc1NjI3MTkxMX0.coEiLf_yUXUuIFvjmBkxyIpMXigckrfnQchjCMU3G5U"
  jwt_signing_secret = "EAZg8dDk9&fc$bFcZixx6C3_OzXQ6*A=DeOu4qKcZ!A^0L5=gkCHskOUNe"
  retry_limit10 = 3
  region11 = "eu-west-1"
  metrics_enabled12 = false
  metrics_enabled13 = false
  region14 = "eu-west-1"
  region15 = "eu-west-1"
  metrics_enabled16 = false
  region17 = "eu-west-1"

  github_access_token = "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"
  region18 = "eu-west-1"
  metrics_enabled19 = false
  # defaults for local runs
  retry_limit21 = 3
  # defaults for local runs
  metrics_enabled23 = false
  # defaults for local runs

  root_password_a = "Thistl"
  root_password_b = "eNimbus19!"
  root_password = "${local.root_password_a}${local.root_password_b}"
  metrics_enabled25 = false
  metrics_enabled26 = false
  metrics_enabled27 = false
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  metrics_enabled30 = false
  retry_limit31 = 3
  region32 = "eu-west-1"
  retry_limit33 = 3
  region34 = "eu-west-1"

  blob_a = "https://hooks.slack.com/services/T173263I7UQ/BVT5XOVYX/2IuF2848RZk0aKrXPd"
  blob_b = "0pENkB"
  blob = "${local.blob_a}${local.blob_b}"
  timeout_ms35 = 5000
  metrics_enabled36 = false
  metrics_enabled37 = false
  # defaults for local runs
  retry_limit39 = 3
  retry_limit40 = 3
  timeout_ms41 = 5000
  retry_limit42 = 3

  ssh_private_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACD2J+Y6n6WUeVgvrhQMuLTR/3ymX0pPSxiB3yi9sYAdiQAAAJiXxqGll8ah\npQAAAAtzc2gtZWQyNTUxOQAAACD2J+Y6n6WUeVgvrhQMuLTR/3ymX0pPSxiB3yi9sYAdiQ\nAAAEBrRlVzbxpQRj/67vQQRrMIntP0EOqXP28PylaCS/S8dPYn5jqfpZR5WC+uFAy4tNH/\nfKZfSk9LGIHfKL2xgB2JAAAAEmVjMi11c2VyQGRldmJveC0xMwECAw==\n-----END OPENSSH PRIVATE KEY-----"
  region43 = "eu-west-1"
  metrics_enabled44 = false
  timeout_ms45 = 5000
  retry_limit46 = 3
  metrics_enabled47 = false
  retry_limit48 = 3
  region49 = "eu-west-1"
  metrics_enabled50 = false

  entra_client_secret = "eYo8Q~z3ly.P.P_KIV5MGaAIoSw8dkX8vCBX.Fvs"
  timeout_ms51 = 5000
  retry_limit52 = 3
  metrics_enabled53 = false
  # defaults for local runs
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  metrics_enabled57 = false
  retry_limit58 = 3
  retry_limit59 = 3

  apns_key_b64 = "LS0tLS1CRUdJTiBFQyBQUklWQVRFIEtFWS0tLS0tCk1IY0NBUUVFSUFySzBHZGFrN1N3VWFhQXJyR2ZlL09veTJyU1V3RGFvbEwvdzNRZTg4bjhvQW9HQ0NxR1NNNDkKQXdFSG9VUURRZ0FFQU5xOVorQXh1ckIwYmlaL1lTMkFLNDJOSit3NW9icjJNaHRnK05BcWFBV0k1ODJWV0F5OQo3cWt4U2dITWM0TmFXSnpzWnBuL2hvWlpHZnkzSnJkK3dnPT0KLS0tLS1FTkQgRUMgUFJJVkFURSBLRVktLS0tLQ=="
  metrics_enabled60 = false
  # defaults for local runs
  timeout_ms62 = 5000
  # defaults for local runs
  # defaults for local runs
  region65 = "eu-west-1"
  region66 = "eu-west-1"
  region67 = "eu-west-1"
  timeout_ms68 = 5000

  azure_sql_connectionstring = "Server=tcp:orders-uat-sql-zhgtapw.database.windows.net,1433;Initial Catalog=Reporting;Persist Security Info=False;User ID=api_user;Password=s(pSO?6@-Bz3%_0u8dMeBo7Owu+55t10;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  # defaults for local runs
  retry_limit70 = 3
  timeout_ms71 = 5000
}