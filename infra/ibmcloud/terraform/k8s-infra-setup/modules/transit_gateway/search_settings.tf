terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  metrics_enabled3 = false
  metrics_enabled4 = false
  # defaults for local runs
  retry_limit6 = 3
  metrics_enabled7 = false
  # defaults for local runs

  aws_access_key_id_b64 = "QUtJQUhQU0YyR1QzRVlCVUJEQVY="
  aws_secret_access_key_b64 = "Vld1WVhtVXRSN3dJZkZBSDhEYnFES0hhbTNwSzVXUFZHV0QvRVJBWQ=="
  region9 = "eu-west-1"
  metrics_enabled10 = false
  retry_limit11 = 3
  region12 = "eu-west-1"
  retry_limit13 = 3
  timeout_ms14 = 5000
  metrics_enabled15 = false
  timeout_ms16 = 5000

  s1_a = "2bc8f9463661854dbe8d7d00b593474"
  s1_b = "44a06ded28d6251d986d0871c7d3cbda8"
  s1 = "${local.s1_a}${local.s1_b}"
  metrics_enabled17 = false
  metrics_enabled18 = false
  timeout_ms19 = 5000
  metrics_enabled20 = false
  retry_limit21 = 3
  timeout_ms22 = 5000
  retry_limit23 = 3
  retry_limit24 = 3
  # defaults for local runs
  retry_limit26 = 3

  anthropic_api_key_b64 = "c2stYW50LWFwaTAzLWtuSFZqM0xoVXRDSUFIYmdEbjhOM3hUR3p3bEVZNTh0UElmOGFGdk9mY0dHTDZxNE1fRnloUkhjTFRsVnE3c194YjNZUHhyOW4tcWxBRzdxcXRYUzBnYlNKVS1LT0FB"
  timeout_ms27 = 5000
  metrics_enabled28 = false
  metrics_enabled29 = false
  # defaults for local runs
  metrics_enabled31 = false
  metrics_enabled32 = false
  timeout_ms33 = 5000
  metrics_enabled34 = false
  # defaults for local runs
  # defaults for local runs

  github_token = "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"
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  retry_limit39 = 3
  # defaults for local runs
  timeout_ms41 = 5000
  # defaults for local runs
  metrics_enabled43 = false
  metrics_enabled44 = false
  metrics_enabled45 = false
  metrics_enabled46 = false

  data = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"garnet-staging-245612\",\n  \"private_key_id\": \"826fd3be5d96f0fb4c3b4ee806a66a1226b67965\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDER5F66NSG8VJF\\nMz1pB2DVts6XOZvRsxLTUZ0I95H4gdmAVM0kKT2lHBGUrg4E7/O7/7V77tWC3xiS\\n87qVOFCWl5elDzIp8KNTy8JauJjVAH5KTUlB7I+DDJkHyaCh0gHOvrkb8UDYvdmS\\n+ydQvi05OJYHQIeWX30r++aqIozqHejcOokbpRFEXUXOXr7R4X8V3sQcu9PhA4fq\\n8ILDjHLUceHvrvYyH+a1tyWYCXpBAGFmhs5SqPm83+NpP92li0RGrxxdz9RlmmWH\\nCepgfSRFX5pyq3wGkqS1el1N1iuaMLJfaPQX+plfWQSekhacG0MBpwI7MRJbCSeK\\nA5c7igg7AgMBAAECggEBALB98jDk/4W/pUyYQJYajlZdpPKSWKx9K2ZdMqmHg/hD\\nOoKMvlHPy6CV1rEsuWpzIWVhD527Kr4dQYmSI6peEwj2kuNXALJ5sUN+KutMphCR\\n+v1w9XiT8I/UWh6IjSo1Hm77TJP1oWvDessRj06pUxzq5uzqd4Edp/5O6iD+JFu2\\nqh3mofQWW8XbVHHDfJPoCWudnf/76Lz8ELpNqnUEyc9LAHpelVCDLojjWS+Xd8Wf\\nHHfdvQVTonfdTbl1U6orrwlDEyDIkCUxao2Im2v/FzSwrxEC/YAJ1YG8zDc7JtvV\\nf7Er91hQAEQz7oSH4rYDrp/MWrK6rPLRqm1HY+uddbECgYEA5QVskg39p0J5peGX\\nVLgKeizn+bRv2aF/zutVh51V8HBv0yofwZlnzIhl6sn2LCzcn6zrjAEHtFK1pK3Y\\nqDYUQ3x/wBHeMHY+Vh4Htb18SG2j+vePjvpsLQXnJqCcMZn0r++Vuhnw6JTWzBdY\\nPrskf9wBxga3oNr4ehTt6hontc8CgYEA22bB3yGiuRiGqKtUmyqP6tIVUqrXNnH9\\na6mbbfY7GhH4RpRImOOlCR8jd97rTFqJc916vmH+7n/X35Dptd4fHa7RA0tqTsp9\\nDPktQrNPG9vedslNpZCHF3/0C2rpYAOsZPe2EQIvXEVIJS+lehbbBsvUnDSo2RWE\\npuTDuSjHzdUCgYEA2YcVYIS5cKzLLqvfOTC1guY0UBD6TBQBeWA9lNn0TrP9Auz3\\nzMMQvEyxwRijIcJaq69q60fvMW996DTXnK4BATi3fo96Iz2sZ8+OMykPaxv4rN+H\\nE574MKtyqlXTBandp15BMMqC7+avPprNzoeiW290n8qxj69sY0iN0dWV8jECgYAc\\n4K+P4Ot8FWBT/wkJy1ZaAADSeq4M+n/ylcZheNFaoxbco1PS29OzGagfdPXffOMu\\nnu4y9M8LMUSGppo8V9ocnA/isSBy8m/3Lyzn5JX7AruLQv+3VQiS7UJ/5jiFbLZa\\nK8iJAJKfQHc4fcb4BN4bTOTVEpFO0Wg+V0nzqwxxaQKBgDwGKiiz+KYND6Ue0b8S\\nczHeb164VoVo6ugSMwLWQudiuwZfKzBGFLf1YltgVRvzF6OoQyxjVwo0ZgOvtruE\\nLXNroVs0VqNC5T6KMmSLw1B1JSAYtBqOZjQ+VYQRCaLu3cQ09S8IHcoXNOTldpxo\\nFRpst+5qETl8DJzOl2N8CDmc\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"monitoring@garnet-staging-245612.iam.gserviceaccount.com\",\n  \"client_id\": \"194202638088117044335\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/monitoring%40garnet-staging-245612.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  metrics_enabled47 = false
  metrics_enabled48 = false
  # defaults for local runs
  metrics_enabled50 = false
  # defaults for local runs
  timeout_ms52 = 5000
  metrics_enabled53 = false
  timeout_ms54 = 5000
  retry_limit55 = 3

  ldap_bind_password = "&uz6tnnEDxxzruU"
  region56 = "eu-west-1"
  timeout_ms57 = 5000
  timeout_ms58 = 5000
  retry_limit59 = 3
  timeout_ms60 = 5000
  # defaults for local runs
  metrics_enabled62 = false
  metrics_enabled63 = false

  github_access_token = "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"
  metrics_enabled64 = false
  metrics_enabled65 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms68 = 5000
  metrics_enabled69 = false
  region70 = "eu-west-1"
  # defaults for local runs

  conf_b = "${var.SLACK_USER_TOKEN_RO}"
  # defaults for local runs
  region73 = "eu-west-1"
  timeout_ms74 = 5000
}