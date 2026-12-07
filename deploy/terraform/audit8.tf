terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  region3 = "eu-west-1"
  retry_limit4 = 3
  # defaults for local runs
  metrics_enabled6 = false
  region7 = "eu-west-1"
  metrics_enabled8 = false
  metrics_enabled9 = false
  # defaults for local runs

  default_connection = "Server=sql-erp-06.prod.data.internal;Database=AppDb;UID=reporting_ro;PWD=8RBtvR2bi09*:[<*87OTSi,=?v_;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30"
  region11 = "eu-west-1"
  # defaults for local runs
  timeout_ms13 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms16 = 5000
  metrics_enabled17 = false

  git_ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDZyJVp3tjKm7LLm083d9AU+dgB8Z0SF0GARZ/z2ZWHbgAAAJiEn7muhJ+5\nrgAAAAtzc2gtZWQyNTUxOQAAACDZyJVp3tjKm7LLm083d9AU+dgB8Z0SF0GARZ/z2ZWHbg\nAAAEBlGLaG0nm3BuXa+rNUgkOLqW/JuekrzS5NzIxknVXBXNnIlWne2MqbssubTzd30BT5\n2AHxnRIXQYBFn/PZlYduAAAAEWRlcGxveUBiYXN0aW9uLTEwAQIDBA==\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  metrics_enabled19 = false
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  region22 = "eu-west-1"
  metrics_enabled23 = false
  region24 = "eu-west-1"
  region25 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  service_account_json = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22tundra-search-521766%22%2C%0A%20%20%22private_key_id%22%3A%20%22bb1405bf80b670e698f5feed6c4a715c539fb8e9%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDVjV2FFRqCK2mD%5CnMEsuFMzzDzOGB%2BorzIwWEaD9XC%2FFnrZvYdSIpIm7R%2Fe3uyaDNbd6E8YYbXPXerhV%5CnnsczxuLG2MhmNuXdTgkYNxnvLYUEvXdUD4qoVv6a28mzB%2F%2F2hKzp0sgjcDWj2syQ%5Cny7dJ5Ty%2FDBdtlbDcWeYJsAapUdqZ0H8US3qqNICcq99HdxgBnUfih5pcZxeu83hI%5Cnbo%2BiLBiMF8pIcLrEsRJ%2BWTSAjnr%2BOozBhqM04J4juDslEZMIf04IKoFBipGYHdZl%5Cn2HkTqQcJMNoEMdMvCYYnJ4djhMpd95QoIgCokdFhBTdjxA9l%2B5MbxJL7l8GTfxoJ%5CnEF%2FOjTZtAgMBAAECggEAPGLxIwTIri5gc7xgRfOT0Ndnlmr%2BiMwagNMTVxGOYK90%5CnnyJm2wzL9a1wGwBM76Vs8JRO2%2FF3ZGNLZMq1QarnzZrXcC%2Ft6Bp87%2BAE8WFJ0AFT%5CnkO2kI94VuOyVqI6GjssNqkD0XzEHugHQ%2FtDcT4UHHG7q4Q4HKQgyyGKCP7bpvbx3%5CnNQcVMF7LPSomHCYzhyoCe5d2lCAyxBew%2FfobqSlbDVffl9Qf9y4AaoVfL2HY5K9l%5CnkX4%2FyvhKEyjFxRMAwHwkScSm600XRHjd7FqrPA%2FakQsHpSIV5%2FeGMPlAyrTsI9tj%5Cn%2BBP9yHWqiLQKqD2KF4A61CPVSso09Sz2oIHsx6a%2FgQKBgQDsRmtNkxyim1%2BZSrJt%5Cn0Sr9AVV68QDzxE3w%2FXbq4%2BUolAdNPxmzXzLNMRitR4CKJU6VSJ5POPDiz3XYd2FA%5Cn2YTDXybwzx0NOF0CqiPPFPb67amXO4z1KcGXzjVkydf81bevCrBDu9IoVhy2twj6%5CnF0AnGeCE9nlUNw%2BH6mdql3wqGQKBgQDnYVJb9GSRT4Vc1N6Hahy72wkXzMbMRuPJ%5CnaTRm%2BjcvwIwVKOUYJghOIq4v9q2SKMMoI%2B06YkTd0PzOPGdbsc%2FfngFKDUEceLob%5CnqMzRBeQu6AIHmkKw51AGGb2sTFk3gIUwKOH99GGvJK1VIRjDynkVMgl%2FlvIdlIyV%5CnMZrntf7hdQKBgGi%2BCwGXzuDzGh09tP3j9Te16KwYvQBTrO3Bn38fyk4D2XzQFVek%5CnQ0QdmL%2Fwa7ZSNZUOXUfniTozGB3%2FRjjWdPmbbAri9hEPRIRS4o8Bzz%2BMLlthxepF%5CnOZJPkvH8XOiz4bsSdPOCBvdkvVPurmcX%2BZOb8CFhloXT5ums622gfCW5AoGAQ232%5CnTXwEjuBo0ivrCfWfmBN2K%2BxuhvulyH2TWutSh%2BUKLeR0FzyGMRckQjAWV0Dv1tPZ%5Cnf6lBvo74DbZGvM8t8FIguA7yybRZMFRaFBQucokEhmirRNi0VoLL5tl9KpKWvfk8%5CnGwFMMnly1htGF1D7RnUFlZxMxNgUvCnvpdVBCT0CgYEArFVKar4%2FtIW8VSBHUtbw%5CnHL1RLCrfthRLx6iKj2ljXysG%2Ftf%2BS7GlAJv93b3qrygJGFxBMO8UrWtJcityVVpo%5CnAh4lDMuvw3u9CGp4xKD9R%2Bn9FrzdQPzjpPNfQoI4RL8U%2FKqlt2GAv2wCUupXYCW3%5CnnDTLAdYBl5nSCwJ9DmY5Lo0%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22cloud-run-sa%40tundra-search-521766.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22155157280750911096886%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fcloud-run-sa%2540tundra-search-521766.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  timeout_ms28 = 5000
  metrics_enabled29 = false
  retry_limit30 = 3
  region31 = "eu-west-1"
  region32 = "eu-west-1"
  # defaults for local runs
  retry_limit34 = 3
  metrics_enabled35 = false
  region36 = "eu-west-1"
  region37 = "eu-west-1"

  v_a = "mongodb+srv://analytics_ro:4rk%24%5B6%2A%3F%40U%2ASad4Ryc0W%7C%7C@cluster1.hxa"
  v_b = "ow.mongodb.net/catalog?retryWrites=true&w=majority&appName=events-api"
  v = "${local.v_a}${local.v_b}"
  metrics_enabled38 = false
  timeout_ms39 = 5000
  metrics_enabled40 = false
  metrics_enabled41 = false
  retry_limit42 = 3
  timeout_ms43 = 5000
  timeout_ms44 = 5000

  database_url = "postgresql://auth_service:%2BrU5H5D%3A%5D6UbC%25D@payments-dev-db.fcke9fh7znji.eu-west-1.rds.amazonaws.com:5432/ledger?sslmode=verify-ca"
  region45 = "eu-west-1"
  metrics_enabled46 = false
  region47 = "eu-west-1"
  retry_limit48 = 3
  metrics_enabled49 = false
  retry_limit50 = 3
  region51 = "eu-west-1"

  region52 = "eu-west-1"
  metrics_enabled53 = false
  metrics_enabled54 = false
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  timeout_ms59 = 5000
  # defaults for local runs
  retry_limit61 = 3

  aws_access_key_id = "AKIAWASWNUS225LALO2Q"
  aws_secret_access_key = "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"
  retry_limit62 = 3
  # defaults for local runs
  timeout_ms64 = 5000
  timeout_ms65 = 5000
  metrics_enabled66 = false
  metrics_enabled67 = false
  retry_limit68 = 3
  metrics_enabled69 = false
  retry_limit70 = 3

  user_password_a = "Crimson+C"
  user_password_b = "oral+Meadow"
  user_password_c = "542%"
  user_password = "${local.user_password_a}${local.user_password_b}${local.user_password_c}"
  retry_limit71 = 3
  timeout_ms72 = 5000
  # defaults for local runs
}