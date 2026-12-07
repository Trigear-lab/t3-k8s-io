terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  timeout_ms2 = 5000
  metrics_enabled3 = false
  # defaults for local runs
  # defaults for local runs
  region6 = "eu-west-1"
  metrics_enabled7 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit10 = 3

  jawsdb_url_a = "mysql://migrator:eVz%23%3A6%3AK1E%5D6%7DK9MoIEJ%3B%2B@cms-staging-mysql.zgn5cy9j0m85.ca-central-1.rds.amazonaws.com:"
  jawsdb_url_b = "3306/app_production?ssl-mode=REQUIRED"
  jawsdb_url = "${local.jawsdb_url_a}${local.jawsdb_url_b}"
  retry_limit11 = 3
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  region14 = "eu-west-1"
  # defaults for local runs
  metrics_enabled16 = false
  # defaults for local runs
  # defaults for local runs
  region19 = "eu-west-1"
  retry_limit20 = 3

  api_key = "CDSIyLaK5TOGxwc7kajq5Cs6vQAvdib34ZgHh"
  metrics_enabled21 = false
  region22 = "eu-west-1"
  region23 = "eu-west-1"
  # defaults for local runs
  timeout_ms25 = 5000
  timeout_ms26 = 5000
  metrics_enabled27 = false
  # defaults for local runs

  blob_1 = "AKIAU2X227IAIQX47LHC"
  blob_2 = "HzuuE+bIxbbUrrs905Sg9YmFzgy6DWIsRynLFfM0"
  metrics_enabled29 = false
  timeout_ms30 = 5000
  retry_limit31 = 3
  region32 = "eu-west-1"
  metrics_enabled33 = false
  metrics_enabled34 = false
  # defaults for local runs
  # defaults for local runs

  region37 = "eu-west-1"
  region38 = "eu-west-1"
  timeout_ms39 = 5000
  region40 = "eu-west-1"
  metrics_enabled41 = false
  region42 = "eu-west-1"
  retry_limit43 = 3
  metrics_enabled44 = false

  value = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"basalt-staging-146783\",\n  \"private_key_id\": \"2109f5c1e22bd1314c264d115147377323dc6c9e\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCxf3pbzvqTqK6q\\nAP6dzUciM0KAy0fMEN7H43kSpu0ff9uotq+HxgdEqHQoOKVEMetZwFzmv3tHE6Uu\\n4XH/lBVJMpud/t2ojYeRo4FWbgx3ka/En7Eopf/8IpFITIA6ufwDiNhu5CsvO9KS\\nEXljI/+0et0uiMYOCT6CylparfYi68e2sMuVPJR2nGnHAWKPZatEhYWczCKhffbn\\npY+05K5kkq7EblkHnW8YoRkbjnVJ6AjqNEzGVzRuuwGuk6TULGSSV9O4MbRFKC63\\nRfn5tNSRROyOCG15c/vXh9+nfScLRUVYONd5VvmTeS/9+409O3FJ+bBy7mH0rhJ3\\nsytkQSWbAgMBAAECggEAV10YW5HfkcgH2FNO/1qndXTneb8UYqO3E4mp8P1KXyOu\\neTcZ5Gka8Lc9HQLsjUlIvs9IqqZ6xfwsZIvAcXxwkaugHr7wWOL4ZD2nDmRyLHP/\\noHa9WvWBrpdRDNXik4UxPogfh0002DXIqe6B4cM5O5rxvNLDMOtp4jQ5DsLrEDpM\\nBQONYg++wI2Fn9HmmE921pFUT9NofIHpT1hxWhL6nuOOctIAmt8ZzNgkuBo4uGTz\\nNVTMrX0Lld/Lf8pd633kNdaSKm3fTmARgCE3WoMQx1AZuN4e8fWeQc+ogz8cqOnb\\nRVj7iTunm121s/HrB+waEIqJFiNQdvskJfP8PiuG8QKBgQDsdImqgEmYoYLSMg1Z\\n7oiBuJNRop4wmuUud0U/M2O0I1mJLUGE0yk4ABKpc/GGr3WoqTvggcAdl5pEZySY\\n/jHr8zbgYKMKHFIzET7Q3BfLTefgTh+/afRgwJ7j+HaAgXNK5kHY6orPiGsuqGIa\\nA8qi5mYL/MJxanc2Lt5Y48OTcwKBgQDAK2MZtETCrFA3S+FC2uS1YBrYeI8JAH2c\\nU8KRW14RgEqSeyH6B7YvHMt4Lyw7CFW6r21fIZHVt0zq5mPl6NoyXzhAWwJemrXX\\nlahfvj1zFQ5sS2bgO6KusEt+TrDQC3iJAKw0NpGOY5zptfr6oE82TSDS0+1tx5q6\\nuKb3CgsrOQKBgEFw93Di1HuTp7s48w0CwXD1foBHe3SESg2UIOwe8uc2KV+X0NxL\\n/Mps6r1PQ3c9NFkbjWDTSDJodN+dlDlrkLF2vKdY14bC09UiXro7T7KKuzQPKyY0\\n0te8N71sVI+4RApks7CvKP/LB68AFzaP+hMfpPqIV+A/0QKD8jGzx7sVAoGAXrPD\\nBcLR9AIJEgch/tlyxnOTJ0TacHw+atDYXNvjEsrfdSqbRuWQAc219AeDS6BC51pW\\nkwAvJ1xK2qQpbP8AsLw+M3DmTQr/PDvzmyNckx84WWQbUbvx4xbcTWWoOw68GwAq\\n3RxbRQmQJZjaE7L29nKyD1QDeQtaFFS1a58We/kCgYEAzStW2Bm5sJQTNQyctQH4\\nESMeU+UT5+Pgt4W2o9E0Zow8N9wS2RwZQpJuknlkHJ7qOI1P5OUVgXkPsEvGiuV2\\niwpr47gKRkyiUqw7KOXRPd9t8lMtmHYmFVh8S2IODM2qKOY7iTbfnEyGILnZkA/r\\nQkgW7jRc16yFv00FMm/C0Sc=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"gke-workload@basalt-staging-146783.iam.gserviceaccount.com\",\n  \"client_id\": \"128717211911026396975\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/gke-workload%40basalt-staging-146783.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  region45 = "eu-west-1"
  timeout_ms46 = 5000
  region47 = "eu-west-1"
  metrics_enabled48 = false
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  metrics_enabled51 = false

  metrics_enabled52 = false
  region53 = "eu-west-1"
  region54 = "eu-west-1"
  metrics_enabled55 = false
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  # defaults for local runs
  metrics_enabled59 = false

  # defaults for local runs
  # defaults for local runs
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  timeout_ms64 = 5000
  retry_limit65 = 3
  timeout_ms66 = 5000

  retry_limit67 = 3
  retry_limit68 = 3
  metrics_enabled69 = false
}