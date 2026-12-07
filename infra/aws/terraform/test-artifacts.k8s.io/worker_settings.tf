terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit5 = 3
  region6 = "eu-west-1"
  # defaults for local runs
  retry_limit8 = 3
  # defaults for local runs

  app_secret_b64 = "SnNCN1F+UWh4QWhzaC40UlpvMnNKYnhjOTdZNFgub3FqS1pSdU1EZw=="
  region10 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled13 = false
  timeout_ms14 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms17 = 5000

  header_val_1 = "AKIADEEERJSJIEZJJS74"
  header_val_2 = "qBTsIQh1Z1VYG4YUpEFJohIGrBeIkkuJZv1E3os/"
  region18 = "eu-west-1"
  metrics_enabled19 = false
  region20 = "eu-west-1"
  region21 = "eu-west-1"
  retry_limit22 = 3
  region23 = "eu-west-1"
  retry_limit24 = 3

  aws_access_key_id = "AKIA2LJN4ZSBRI4TDF6K"
  aws_secret_access_key = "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"
  timeout_ms25 = 5000
  # defaults for local runs
  timeout_ms27 = 5000
  timeout_ms28 = 5000
  retry_limit29 = 3
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  # defaults for local runs
  metrics_enabled33 = false

  google_application_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"orbit-platform-190005\",\n  \"private_key_id\": \"8524862a56a070c670a79df8612473868805cbf\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQC3sVXc7Czh2vB5\\nqTBjMR50aIJCPxFmYoRw9pt6UYo+Gx8AbN32aDozaCM2kdtHDVXE61XbrnGDQBry\\nl1b5Q5voiZJyIFpsQnmRcrxQWP92YVJJ6v1ulAbZLSGHut4F95/6saIY5+DdcciQ\\nVKSq2vzos2SJF2epRs34tUrv4jv4+IdY9K6mEpyRoE3krxfgeVmrXtaXVF/fiHAG\\nhJ41yZpB9QZoMuQuT9dSZg6onWz7+R9K0XM4tQ/9UIO1GgvldhqQFm6trKpfgL5K\\nzKS0IzWumTV+QiomO/PDi15l8LvgLcRW3W9STd1/l9ig4lsCPCMjogsFwuTjgS+1\\n0lABFqYjAgMBAAECggEBAIu8LPL3/lR5NkF2QMbUELTA44X9cAEQpGtCTZfI+36v\\nJvAt4NOXCd8dMtxKLCJqtHouA4wvsU4Er/smwRSxJ6LHNE346pA8KTpJq5L7gKnO\\n8sgkKFG77VG8ESutLUQg0OPlyMdlbRtHeSjCGtmV6JokDTB0S3jr0beGQdElqjWD\\nn3NOcifpoyoepOiFYRflE4fIov7hlhKIJVrxT36MNxMdMVRRDzU7nZicsc1zrvly\\nGIxv2kdJuj/QGDiWgny0FjcRkuw5ZuDhDOmaCRIghwAk1FvQe4UD8rIQcDsQokYc\\ngfjLAzdL0+FZLYA+w7NTQ3SIJnzxQOjSOG0PofLhcqECgYEA3xenxjJTO7/QPEWz\\nVYCydb+ZLjIwT7gbaEIXeWePZe8aIZLu7wTTjQSvSc+QhWSVBvxFlijAKPs/nD8c\\nCxtENHt8Ns11v0mAHusvlmJTKUDcgmz140RQwVq1C5wMKcJ2EIILquyJR1qgPY7z\\nYeDyjYg2RwAu4jD2E9FOevuiajkCgYEA0snhq+tCr0s3HNRykIG9KEYLYHIuRt80\\nyt716C68ZiL0VzPB88ttwQNg1nsNRa3gdErY2py6M5Vd4KX9iRD7peB5GPwYi1Zg\\nBYP0QUSmDHyhJHxrfaUH3KexqHQCwfXLTBPE9eBypYCUkWDOPjScUL912xplkgZm\\n/kcWBSy1gzsCgYEAxM9Bm3/aHePh+Moko1GeHnKg2Dg+lpV82EU2IExUHUEKdIQD\\ndal0V/vCCAOtI4DQWBFF8mqQ25aLT3P9cW7khMhLlK09KzvUY3Jn0Ot9Ie+umQE3\\nCv/BnlI/VbacpFqBfZ68XFW/5cr1glkSLU8dq+52s7xdn/5BmMoVyjkj10ECgYAV\\nzoTmQER51hIxjVj80i87h2ON6sIW2uifREm0Z4FeH6efjd821YjZOvw9tCU/XCmo\\nXkXo9+XbiExZ/VIpZ/RgyMQ+bXYslBcC+w+94Ng82nfhSm3kZbpWfZLHlpjicAdE\\nK5doyHuT26WDFLzBerfhMq2CqUxwuvDUxY3loyZ0GQKBgQC6J/etleo7GxFBCdkN\\n08jeyqpKZDn3hPD/oQPTI4LqBzOpelIWUl4eQdt5uERscUTJ6XMHOPSblWjgtJXO\\n4gGB3S6pkRcdscFk+El4X/iGHcpJIxS86iqxIuWfO2ESenJc0Lld40XgK1dYPzvT\\npWhK0i9sIfl0yOz2YbSDDFSZ8A==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"pubsub-worker@orbit-platform-190005.iam.gserviceaccount.com\",\n  \"client_id\": \"194346722246515960080\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker%40orbit-platform-190005.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  retry_limit34 = 3
  # defaults for local runs
  region36 = "eu-west-1"
  # defaults for local runs
  region38 = "eu-west-1"
  # defaults for local runs
  region40 = "eu-west-1"

  aad_client_secret = "MU~8Q~ckBNsNR9jekD~GuTm-DjequbaPK3zeK~ER"
  metrics_enabled41 = false
  timeout_ms42 = 5000
  # defaults for local runs
  timeout_ms44 = 5000
  metrics_enabled45 = false
  # defaults for local runs
  retry_limit47 = 3
  region48 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  # defaults for local runs
  # defaults for local runs
  timeout_ms53 = 5000
  retry_limit54 = 3
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  metrics_enabled58 = false
  # defaults for local runs
  retry_limit60 = 3

  mongo_url = "mongodb+srv://catalog_rw:fcSeLuV84KNoV3I9yZt78WO8cEyW@orders.tzfsg.mongodb.net/analytics?retryWrites=true&w=majority&appName=payments-api"
  # defaults for local runs
  # defaults for local runs
  retry_limit63 = 3
  metrics_enabled64 = false
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  metrics_enabled67 = false
  # defaults for local runs
  retry_limit69 = 3

  ec_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIKMoMlEcMvlU7nuDF8aYBbP5HaVpEI07nTb2S6HaqW/noAoGCCqGSM49\nAwEHoUQDQgAE/EeZ15DUN0WKZVIAdUnrf6gNqpPh29cfQeNgH0EhBtTwHr8lqkOx\nK+UGupF2BT9zB0J38NUrBtdu/ehRM/vqsQ==\n-----END EC PRIVATE KEY-----"
  metrics_enabled70 = false
  retry_limit71 = 3
  timeout_ms72 = 5000
}