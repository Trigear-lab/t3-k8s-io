terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  retry_limit3 = 3
  region4 = "eu-west-1"
  retry_limit5 = 3
  retry_limit6 = 3
  retry_limit7 = 3
  timeout_ms8 = 5000
  retry_limit9 = 3

  gcp_sa_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"orbit-payments-391688\",\n  \"private_key_id\": \"6f693299038921f58042b5830c6dba2a7a7736b5\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEwAIBADANBgkqhkiG9w0BAQEFAASCBKowggSmAgEAAoIBAQC+l4Z90wyfbQTI\\nFPsuOrHFW6alBiW6qHK00Zj1HFLOZCi2shc49X6FOGTjjXmqrJZ6CwpSs1AdyJeQ\\nhiVAaPaP7WRvjrNcNos6vQwkIMl64cZOR4Yc8leSPBIYk3vB9RSPf+kIFdqziGLP\\n/qLyve5qs4B/ezAXi0iDRM2s0GRHaW63ylQn11w7rgwkjKOlTQHjqAg4lPRgCe40\\n2Wal35jNqV2H9GoowejYNi9+MViPgU2qSiY6G5OkrYkwKwlGDvxgZMlBUB/Y/XKv\\nRt6ZCW6t+pleHeOgejOqE6tJLC4duEhYnOKXZhbm8wCltQoiIXGmAuG8R530OwOT\\nCUBl1uGRAgMBAAECggEBAJuT4xQoyGAHROTyw4scHGsnAmQpHXk98cyKX5qN0UZq\\n2hUwUOaM9wdWXnylytA4a+kZxAZ4GwkE6jvuVNA8HjCkrtylluHKIGMFWLjRDsbB\\nL/hMSDyu0i8r2/W1xkswfOUam6We+VSeG1L/4BHYWps9BcKKU1qUts94xY+w2Hq1\\nPBdGNYw3Td6kkUYiWVk+l9LdgZ2VWAtkggM5X1FHwLKozA+vf5FVCFKGv3wC2zva\\njhxklbCoQbuUGSVBYZ1GZLk5ugZQJ4XiBFFQj+QeyMBMC+/6hZydrcK0Wl5zwdzK\\n7In+nzDWPMmqZqi9TSHy5mS+gm49cWcpZxzDfPYcNAECgYEA4c6Odk5aGX1B9U85\\nvAk2iTK07FZ47e9uEtBuBOeRW/hBoaxkbbGlpyo/EeP5heMQhRaBPRizCcONkj1k\\nW8/WYQ72GxrwGc8yCa2BzvawRfI1nA6IhS2wwIEaMzQJtjJXqQsgKvcOHCu6FEpm\\nOfi3MGR8kJshY1EPMU6WLyT1RVECgYEA2BOMiJP4DS6baCMhTXjNF9WQtzu4L6XB\\ntPer3ICy+mqPpQn6Me6ygyeDD+c4wntCEv+uRnPa1EXPBvLg+6t7TLYoAnFq5E5v\\n9QJgyeFR3e3VnNCbk9PyUcVldXwtHT/bwGreRRP7yY7Sw8p3VLzcKu3rwBomJj/B\\n1vTJFHiZyEECgYEAq1SMp5tfpcNyjmzkg5YB+SuuNzyNWQu4WzImqDYEBuJg+gjR\\n0qFd7W6SmEKAC2R0Hmcq/G6HOjtUaceHJFqYcOBnP726u/qIHuu1eJGYwhm7L4Of\\ndl1qpUXP2VX8oG+mL68vYyo9XIaZE9g3pHjglilIkngCZ1cTzfew4GiMaWECgYEA\\nuNw4vlyBup1mPbjYdBRmuv5u+iSwlqskR3QhZ9v/w7hJPrSDhhamSQkT2xZB/DlB\\ntUljy0ixLiyvS02d6BK0wVOSdUydW8gzhpVLQ0xvIwSoXaongFizFvxfqhzb6AtL\\nMZr8oHLRVobHkNR2NVwCrQOyTz7P5qdjakkwg0AOqUECgYEAsGsclw1egSrW1IR4\\nXeFft0DyP6YLUJug60msAEXgAlWUw35YnuGFr2aF9CHYh7rINSTmzQtrz5uyjs+s\\nGBdCblRfc670I0vaT+i6tFYBtMchxV+S4AkT975Kg5t2UYjSixu2m23zxNJfKIRC\\nyfDxngRSpP4ax2R4Qb6dmTPOd+A=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"bq-loader@orbit-payments-391688.iam.gserviceaccount.com\",\n  \"client_id\": \"165070523319142884370\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/bq-loader%40orbit-payments-391688.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  # defaults for local runs
  # defaults for local runs
  timeout_ms12 = 5000
  metrics_enabled13 = false
  # defaults for local runs
  retry_limit15 = 3
  metrics_enabled16 = false
  # defaults for local runs

  # defaults for local runs
  timeout_ms19 = 5000
  metrics_enabled20 = false
  metrics_enabled21 = false
  region22 = "eu-west-1"
  metrics_enabled23 = false
  retry_limit24 = 3

  region25 = "eu-west-1"
  metrics_enabled26 = false
  region27 = "eu-west-1"
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  retry_limit30 = 3
  retry_limit31 = 3
  timeout_ms32 = 5000

  # defaults for local runs
  retry_limit34 = 3
  # defaults for local runs
  # defaults for local runs
  region37 = "eu-west-1"
  # defaults for local runs
  region39 = "eu-west-1"
  metrics_enabled40 = false
  retry_limit41 = 3
  timeout_ms42 = 5000

  timeout_ms43 = 5000
  metrics_enabled44 = false
  # defaults for local runs
  metrics_enabled46 = false
  retry_limit47 = 3
  retry_limit48 = 3
  retry_limit49 = 3
  region50 = "eu-west-1"
  # defaults for local runs

  region52 = "eu-west-1"
  retry_limit53 = 3
  retry_limit54 = 3
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  metrics_enabled58 = false
  metrics_enabled59 = false
  region60 = "eu-west-1"
  metrics_enabled61 = false

  timeout_ms62 = 5000
  timeout_ms63 = 5000
  timeout_ms64 = 5000
  region65 = "eu-west-1"
  metrics_enabled66 = false
  # defaults for local runs
  metrics_enabled68 = false
  timeout_ms69 = 5000
  timeout_ms70 = 5000

  metrics_enabled71 = false
  region72 = "eu-west-1"
  retry_limit73 = 3
}