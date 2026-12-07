terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  timeout_ms3 = 5000
  retry_limit4 = 3
  retry_limit5 = 3
  timeout_ms6 = 5000
  metrics_enabled7 = false
  timeout_ms8 = 5000
  metrics_enabled9 = false
  retry_limit10 = 3

  label = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"nimbus-dev-405692\",\n  \"private_key_id\": \"092b8618805d98aa59ea67134179384d66bdbb3a\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDlVLvMYNLpT/vW\\nEkHzqwi85bR3joHPfMullpATW1yHAyTH9D9atiR83JC18NxMpwgwti2fTiBcHoQs\\nJADGY9UP9gbIkiG9XIDPxWJWksjab9wT/BDzZJIHq7qQYmlUGARKU8XhAe3nMpVy\\nPpPy2HQbEIBXXf4iahbNAZCrdRXUHsMDQRa6mayx7IJNWcaEBqz+rCDR/1OYBSS0\\nEOFV5O4fGyenVmatVdDAezfOHKayLqFQ21MrxBwpa1ThxJH4cY7enjf5NT7mif4j\\npjszw87u7pszS3gRWvxN4DYrHtAXUKq2WMiCtNsnEko0kbVW4uai9IfIJjZ8I4xd\\nIR0bCbWxAgMBAAECggEBAN7ZsUjQygOJAvsqcMZdbLdLLEyFweUjqy11GvqEbGyS\\nhHp+AdafauOe3ky/CwS9x7q2Pa0xmUaLLPtL3SjsOE4zULI1Nu4xZscAUyg3qVCD\\nJMSSzNIH59Pmb/wAdcQPNpQXxhF583oYcJs87j4tUt498cl0gBFnMFL082V5+MVP\\nbBbnUu4mZOxdz+guylXpekJCX2ge5JY0EoMZXSbhS2vyvWERvmH7GB9/x5IS73di\\nhYOELCRp2bo595iVGEq0YF/K9u9AZMM7T/G2G6xRGwdrEz8vZu1TenT4l9500xTt\\nfB9rESmX2XrCk1Sfh0vITAdTEnXws64KIvJdWhRW7AECgYEA+s3V+ky8M9FzUof9\\nGYK7M08ZDgvo+50tdy8LL1jYU24uwAZRcVPXHhPd58hy/QSuPZ417fzbkb7kz0q6\\nudVmrAlPMiuYMG0lcZ3aS3y8ulgLiYVvEnjcKLyFdlhFTifYLcQh38T7EncUqmrc\\nwydwdXNnjXjt15WPclRvEW4e63ECgYEA6hUDZKq0CTM84G2vBeVQWLyZn3baIvJK\\nLbKjptYsDtBNHpgimTWNVmv+Kj2h15cmzQg5e0HuFVoEd2fujOpbWpLrqq+Ti7Em\\noaeRDpr0UZZogM4XzQBw/87H1sCVwH4IuMXjNwL/pcLY6T6iiB8/urJzWC719RS1\\n1v1vU9PrzkECgYEAr2vvQZ4QeTIDtnM1fXVqGG43uRJtiCgc1+MIsLo0vM4xVtBU\\ngK7CpOACcw9KFl0Cvkh9shMNRLi/c5nyVu7DXIs6YH4Lebut1/Uv7WK24qOYljzF\\nPqdYXgnWU7tT5mGKHCC2DLzLW9P8mWIbPUjFqPDqOhKeUQ7kAXS7JvbeG5ECgYEA\\noPNN3/vXyrOmWhJQ09b2xez4HENWfczm4EECcYa1yIHFZRHqSDogMpoSquyxyVEu\\n5q+PBocwsxGwHIIj7lR99+spi7Up2FU4YNKc1NQKxcaLmHUcvGJfUCTYF3tX/IEs\\ncg/uyTaQnWM6TjY4/yutYCuvT6UKjTduSKL91z/R1YECgYA+CHqLeE7oFm8YNPWN\\n2CxM/RRwJdgHPky5PstVYgc6oDcsO4vk5Odtae2nkGiN2WRPh8NlNFBHhwnoqqEu\\nB/S6XLTfn+Ko6xa0KnfNpfwZBOT7SQ7Q+HApSJlNn3UCM7azh3HGbuMUpYx3rbcd\\nO//gmGTu4TKFm0rh5XeCY7EoqA==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"pubsub-worker@nimbus-dev-405692.iam.gserviceaccount.com\",\n  \"client_id\": \"107175958219374163899\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker%40nimbus-dev-405692.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  timeout_ms11 = 5000
  # defaults for local runs
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  retry_limit15 = 3
  timeout_ms16 = 5000
  region17 = "eu-west-1"

  celery_broker_url_a = "redis://:E97bQ1qVVpoDswvwI%26%24Z"
  celery_broker_url_b = "h@redis-pubsub-03.dev.cache.intern"
  celery_broker_url_c = "al:6379/14"
  celery_broker_url = "${local.celery_broker_url_a}${local.celery_broker_url_b}${local.celery_broker_url_c}"
  region18 = "eu-west-1"
  # defaults for local runs
  timeout_ms20 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms23 = 5000
  timeout_ms24 = 5000

  setting = "V3uF_htub79VXgFK-ZwuVe9CSv4_r6_HgMxgkAlfBiA"
  region25 = "eu-west-1"
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  region28 = "eu-west-1"
  metrics_enabled29 = false
  retry_limit30 = 3
  retry_limit31 = 3

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnYXRld2F5LWF1dGgiLCJzdWIiOiJ1c3JfTktjZWs0MEd0aktDRGUxWiIsImlhdCI6MTczNzg1OTg2MCwiZXhwIjoxNzM4NDY0NjYwLCJzY29wZSI6InByb2ZpbGUgb3JkZXJzOnJlYWQifQ.0czd9EUP64mVnfOhemn7VxsvV6iGd_kXXq4rj9Wxvew"
  jwt_signing_secret = "6Tz~=qqYN7AYqRG^bJp#Ly5w4pp5=~13zFtfKgKqAL-&"
  metrics_enabled32 = false
  retry_limit33 = 3
  region34 = "eu-west-1"
  metrics_enabled35 = false
  region36 = "eu-west-1"
  region37 = "eu-west-1"
  timeout_ms38 = 5000
  metrics_enabled39 = false
  retry_limit40 = 3
  # defaults for local runs

  buf = "postgresql://payments_svc:l2mO026iZJ7mTjmnIyaayfHHN68AuI@payments-uat-db.8bsl7unz7srz.eu-west-2.rds.amazonaws.com:5432/scheduler?sslmode=prefer"
  # defaults for local runs
  retry_limit43 = 3
  region44 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region47 = "eu-west-1"
  region48 = "eu-west-1"
  # defaults for local runs

  west_jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJp"
  west_jwt_token_b = "c3MiOi"
  west_jwt_token_c = "J1cm46YmlsbGluZzppZGVudGl0eSIsInN1YiI6ImVjYjZjOGVlLTNmNmUtNGM4OC04YTU3LThjY2E2NTEyMDI4NSIsImlhdCI6MTczNzY4MjY5NywiZXhwIjoxNzM3NzY5MDk3LCJzY29wZSI6Im9yZGVyczp3cml0ZSBvcmRlcnM6cmVhZCJ9.-C97E8HRZivhErCwjPSIRLka65HT27OtHGgr8B5NDhc"
  west_jwt_token = "${local.west_jwt_token_a}${local.west_jwt_token_b}${local.west_jwt_token_c}"
  dev_jwt_signing_secret_a = "bBgGFhFxHRnF$kPNBPPsOA-czDSj9!cQ"
  dev_jwt_signing_secret_b = "+zHq8HPtsfixfEwV1Svt!OAO7tjAG%al"
  dev_jwt_signing_secret = "${local.dev_jwt_signing_secret_a}${local.dev_jwt_signing_secret_b}"
  # defaults for local runs
  metrics_enabled51 = false
  timeout_ms52 = 5000
  retry_limit53 = 3
  region54 = "eu-west-1"
  metrics_enabled55 = false
  retry_limit56 = 3
  metrics_enabled57 = false
  # defaults for local runs
  timeout_ms59 = 5000

  conf_b_1 = "AKIAOCOSBPR3LFJUFHUA"
  conf_b_2 = "MZUqhOPLy12pXuOII7f9Tkuhgr9zMDWyA9sTuF2P"
  # defaults for local runs
  # defaults for local runs
  retry_limit62 = 3
  timeout_ms63 = 5000
  metrics_enabled64 = false
  metrics_enabled65 = false
  metrics_enabled66 = false
  region67 = "eu-west-1"

  github_token_b64 = "Z2hwXzk1WkhRNVZkWk83d3dQVDBhQlNIS3EyZ0VCaXc0SDMxdjNWRw=="
  metrics_enabled68 = false
  metrics_enabled69 = false
  # defaults for local runs
}