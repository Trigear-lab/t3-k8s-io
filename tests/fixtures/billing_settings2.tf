terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  # defaults for local runs
  region4 = "eu-west-1"
  # defaults for local runs
  metrics_enabled6 = false
  retry_limit7 = 3
  retry_limit8 = 3
  timeout_ms9 = 5000

  metrics_enabled10 = false
  metrics_enabled11 = false
  retry_limit12 = 3
  # defaults for local runs
  retry_limit14 = 3
  region15 = "eu-west-1"
  region16 = "eu-west-1"
  region17 = "eu-west-1"
  retry_limit18 = 3
  metrics_enabled19 = false

  # defaults for local runs
  timeout_ms21 = 5000
  # defaults for local runs
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  metrics_enabled28 = false

  metrics_enabled29 = false
  # defaults for local runs
  retry_limit31 = 3
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  metrics_enabled34 = false
  # defaults for local runs
  timeout_ms36 = 5000
  metrics_enabled37 = false

  x_api_key_a = "hVWH5uWAavRwwO0LNXa4WkBxn1aTRmB0tn01S"
  x_api_key_b = "Y4Hx2Y"
  x_api_key = "${local.x_api_key_a}${local.x_api_key_b}"
  metrics_enabled38 = false
  retry_limit39 = 3
  retry_limit40 = 3
  timeout_ms41 = 5000
  timeout_ms42 = 5000
  retry_limit43 = 3
  region44 = "eu-west-1"
  region45 = "eu-west-1"

  mail_pass_a = "heron-nectar-rave"
  mail_pass_b = "n-otter61"
  mail_pass = "${local.mail_pass_a}${local.mail_pass_b}"
  region46 = "eu-west-1"
  timeout_ms47 = 5000
  retry_limit48 = 3
  region49 = "eu-west-1"
  region50 = "eu-west-1"
  metrics_enabled51 = false
  region52 = "eu-west-1"
  timeout_ms53 = 5000

  anthropic_api_key = "sk-ant-api03-n0l7rMLJOBn4uLbQKlpWWywVU63QtuFw8n7GWkEWY4YhvlI43JULuOP2vG1zApODhfaypXSXGtPpV3DVn74XKzh0HP0LXAA"
  # defaults for local runs
  timeout_ms55 = 5000
  # defaults for local runs
  metrics_enabled57 = false
  timeout_ms58 = 5000
  # defaults for local runs
  metrics_enabled60 = false
  # defaults for local runs

  header_val = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"garnet-search-833066\",\n  \"private_key_id\": \"da5177a070353eba73c8e17a4110ce03fe20feee\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCj3pL3hVsx+pY6\\n8nWzrXqszSX62bLXlKDPkjyUu7iTD3j+Faq8xZOVmHNXFge8qiumCXJBVYkqiG6h\\nUhSPFYTb/q5tVnYqxONysr6hJViG8pleWV3tapJwuPJQVvei8aPt4twufni1AKxq\\nbfYgFtyRuRUnQske+HtwSLbxR6hLt2LVQvaRmq4zvVWycN5OdwSA+OTajc1tfKiP\\noqRgycOnJtgKaWoBtYro31gty3bn07s5D0btpzUthf4lNUot1Rq2gIlwVFmtVdqc\\nVuqru6rofrUk5scMP3vsBjMfVkF8ei945zfCWc2pvAGLo/s7FV4BykDLN1W0qDlG\\nswYoNzBBAgMBAAECggEAbEZ5p1EXM8vWjfZ8rQ84Wotmx/wmPmm3Y8/FdaUfzRPR\\nJ1nbqcWGwbasp2MoE5IBK0FcnCzPaCojpzYb3XsjgVUjnZ0ekR3tB3FxofqSJwCP\\nNBcqh9/+CLs7aLg+Ag1V+q4GPDZWvYpHYj9r/EH+1c6MWpe3Wl5m+YciUgS9/+CK\\nVCzj03FHeJfzgSC3jBhQJap6SUBFbtjKzs0VlDe6cuxQ5Y3Ie1XxQXRWk5Ymf0m9\\njuaP4k585WRweoYYHxyvk/DNaKFrL3PZC0wUgmkmjonNesTFsASUb2TJyK0GFh3Q\\nPXRCt5rJQmNDvdJ3QW8Lkz7jq7ifkDQJHLXBF5w33QKBgQDW14ij4oZEXU3qxsgn\\nFzTBwMAN59Jz9ZmspH/q5LuvJYHDFXx6BllwxHIkX3nRUurNHxUv9zIm2w8f0z2W\\ndisYHKeNVmX83vx3FhcKVw8q9b+XvqMV+gag6ZfnQjOgwpookyesesTOPzJnuYQE\\nhVL5+y7beIbkzhP8IJB7fdFZJwKBgQDDQzPOIHrXogY72Z7o7fb75c/JZNm7dMmb\\nSsKYj1BdkqMIEdkdZtoiCEDQ79o6MlQl4DSu4TtIynRr9L8XqWBYPG01xMWvLqia\\nt2ZVegheraQahFwtAItMmX0WMYcc1RHzQz8sblZGJO82b76vH83ReEVik4jLavKD\\nUWeHKeV8VwKBgAM3RLdXS7U4RFNQWGylX0fLL9TFdJQByCQabkPA2sJbaF7YMn3N\\nHIegmSjMORGWESey4GlQZPLJ8qcCTXi0Gh8JRsTJ10r6t4K81Ol1tidpeE24L87D\\naFf+RyTSC93LK+2RjlV5nPqNXZ7J2x0KNdzCEsh8PGCuaQQsJJ2Em56fAoGAHYat\\n8L9sk+rGMoqnwuUo8dJAZ12+pt/0FG1rm5IgPuYLjQ7V2+JPndHNq0p5n0849jk+\\n/irEwi8LB8AMnVFZZj5M7VKB6gmOKUcOTGKVnWt4YyIcphls9vpGtfJrUerOOhCz\\nHs7YcObo3TxsgyK2BrS/GTbh+pCDd2P52bB2KSUCgYEAskFwlKMYPZp92JRapj9Z\\nbUV/Dr3D22DHwOwXOrZsyuIY1KetQbEfLvYxMR71Q77psQV21YZapWIwzl1sDdCp\\nJRvh+7DlcSuyMRWTETHWgekSIPXA5od6B07kw0dXPDKzkAYsWfwovX7OFhxdNHtQ\\nl7D6Dstogymay+0oMs0tW8w=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"bq-loader@garnet-search-833066.iam.gserviceaccount.com\",\n  \"client_id\": \"188963217744826015391\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/bq-loader%40garnet-search-833066.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  region62 = "eu-west-1"
  retry_limit63 = 3
  region64 = "eu-west-1"
  retry_limit65 = 3
  retry_limit66 = 3
  region67 = "eu-west-1"
  region68 = "eu-west-1"

  google_api_key_a = "AIzazlz_kLAeDy4Du4jx7kin8bX6vuPZq0"
  google_api_key_b = "td1Tx"
  google_api_key = "${local.google_api_key_a}${local.google_api_key_b}"
  region69 = "eu-west-1"
  timeout_ms70 = 5000
  retry_limit71 = 3
}