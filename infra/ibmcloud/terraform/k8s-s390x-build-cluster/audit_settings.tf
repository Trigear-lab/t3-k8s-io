terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  retry_limit3 = 3
  # defaults for local runs
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  metrics_enabled7 = false
  timeout_ms8 = 5000

  azure_storage_access_key_b64 = "ZFZBSThsL1RsbktDOVl5Y1EyVGZBVEZIdXJJR3hqUm1vbkUxY21pUURkL3RjQnJmcUdKYktoWmpzN29LRytXSEtsRFh4TFpkRVZmQXVNcFhBVXduWWc9PQ=="
  metrics_enabled9 = false
  timeout_ms10 = 5000
  retry_limit11 = 3
  # defaults for local runs
  region13 = "eu-west-1"
  metrics_enabled14 = false
  metrics_enabled15 = false

  mail_pass = "1O!kzlwP=mP&K$VAOM.vs793"
  retry_limit16 = 3
  region17 = "eu-west-1"
  timeout_ms18 = 5000
  retry_limit19 = 3
  region20 = "eu-west-1"
  retry_limit21 = 3
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  retry_limit24 = 3

  hugging_face_hub_token_a = "hf_RbFvOdgtJHVFFDzYGL"
  hugging_face_hub_token_b = "dZJxspSnYDfvmJKB"
  hugging_face_hub_token = "${local.hugging_face_hub_token_a}${local.hugging_face_hub_token_b}"
  # defaults for local runs
  region26 = "eu-west-1"
  metrics_enabled27 = false
  # defaults for local runs
  retry_limit29 = 3
  metrics_enabled30 = false
  timeout_ms31 = 5000
  region32 = "eu-west-1"
  timeout_ms33 = 5000

  node_1 = "AKIAHMI5VUBQQM5FTLSA"
  node_2 = "j8kIAasOiXC6VeHX5NfYSLqbObDiIJWx7QalUMHA"
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  metrics_enabled36 = false
  # defaults for local runs
  timeout_ms38 = 5000
  # defaults for local runs
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  region42 = "eu-west-1"
  region43 = "eu-west-1"

  metrics_enabled44 = false
  metrics_enabled45 = false
  metrics_enabled46 = false
  retry_limit47 = 3
  metrics_enabled48 = false
  # defaults for local runs
  # defaults for local runs
  region51 = "eu-west-1"

  google_application_credentials = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22beacon-media-322527%22%2C%0A%20%20%22private_key_id%22%3A%20%22103ae4534ce26a6f5f1bcf9aa53096b5676381e2%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDJt%2FpYrYXNunZH%5CnNq9RjNv7BktfnGSzzxoSDeDyM5tZVtawh61jDLlFNz1fzFyXR%2FHabzN9omDjZxTC%5Cn6hmbLsc7jikAOJVjg8086Vika1KmDLBZ30DKIB%2B1SPEpCHH4KlIKHuhV47yKkXi3%5CnmJXLL%2FhAdLYKnfEDax89XnUi2%2Fylj8a9vxDRQO45R12wsMUnFwVWBSDguL%2B%2BcWOe%5CnEEMyiOa5%2BXl%2BXdsbMhV814z5tsvVFWfJLl3CwtSQweG2R9QodDp4dt2PfmxAE8td%5CnLgz9a1loe4YM4uBPKLBBSmmg%2FfaSJi7dMOhF3bRQ1LiMg%2BwaxpYovNggXKDTAypj%5CnnsCANKbZAgMBAAECggEAcMaLEEjzJbG5rtbD7bPyyMUcHrgxFNYUnUNlIAP6Nlh2%5Cnbvtr1JSogCoCBi0bFvkCHj1NbE%2F8GybmVJLM%2FhWJDaLNCXKZEqn9dLCA%2FmuCKZOu%5CnhJBsiJStJY1CRs6R6Uy%2F0Si2fE52eoIaG4sTNCX9hQu7OvRSarbZIFZO5s5W0bgy%5CnJTVN4HW10k2Esa6hTWhjCXGZcVAmqdzWhfwGw5Cbq2dNZ8OGWftj9N3OwuwbGe63%5CnR6gy2VyK924VKEaMaYyPSQDJ197o9CwbjNWioEa4LQUg6P9KHQL2EmNzAHOzdcxb%5CnLFFNJZVk2tBA%2FzXIHhl82aAAKz9%2B%2FBkig3Wn0CIqAQKBgQDmilu6ElwKc5LlwG6D%5CnNQ352wfTXWfRpW%2F10YDy2jJ5JrIwtdEk%2Bfm4A%2Bc3zrQ5zbzsyKRiGt35owc93PgO%5Cn14uvxTWEr8Bo%2BrNKSNWf5CEjy%2FPjFIyUG4J86fultGWkDDvwL0XyAWCAd6aeN%2Ff9%5CnIe%2BciYbabjkcFyY0%2FM3724zRvQKBgQDf%2Fstk5x0TkAWw9Qrmh1HROY9H5zCRIUDs%5CnU3kXHHpuDOK5I6b%2Bz5ncWkvAe0%2B4OASEdbLvy48xidZGrtx7bALANX2VEYoi4tqx%5CnbBe0C1zRwam%2FRCEs7SFCnnOeVdrPcDqdh1%2FwveAtBxcach%2BrT80sPcBuTU5f37Ds%5CnQjP1kSJlTQKBgQC5tfDoNkvwm2NVMquThFSK1lc6e%2F7a0fMbyTWf7AdGstZOCNi%2B%5CneaQhCPvkZ92kxsgO0h4hbVUs%2BJgnzG4Cvr2mzS0sgstzhaiSCZQUphfQF0aSwYXw%5Cn9SwrZe0ycdyCxtwtwlcM%2BPD86%2BXLhHh%2FcCvuJJb%2BNFZK%2B5bqjk98OEL63QKBgAEi%5CnfU1JjnAm7qBy3VdFoDh7HiqzFR%2FnFzkbQyXG0yfzkMJ3V8U6sADZxEB5X3IDdqJl%5CnJj7ovRT3Kcq54AwQBAONQdGbgSOkGo%2BDiKs004eMf5ukcLaVjPGVc%2Bh9btpWKzXZ%5CnFbdWfug7fPZ5VYe8o8FxnqPwaFE8BN1tiG3aCl6RAoGARLtlmjACsvxfSRA%2FfGG1%5CnINqBFXXREX3YEvTet7uqB28fv4eWlbW7JnwshK0I%2BEQe95PeT5x2AIOIwwxTAq%2FE%5Cn5siqEBDhTgT7OuPuBb0%2BFkCnRXukwGdehRlwpOgZyCkksq8ZxnYiUaQGR%2BHn3d9c%5Cn5%2B4Hs02%2BCVJYUJjn0%2FuBQ5Q%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22scheduler%40beacon-media-322527.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22176123359427101620100%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fscheduler%2540beacon-media-322527.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  retry_limit52 = 3
  timeout_ms53 = 5000
  metrics_enabled54 = false
  region55 = "eu-west-1"
  retry_limit56 = 3
  retry_limit57 = 3
  metrics_enabled58 = false
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  timeout_ms61 = 5000

  buf = "https://hooks.slack.com/services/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"
  retry_limit62 = 3
  retry_limit63 = 3
  timeout_ms64 = 5000
  metrics_enabled65 = false
  retry_limit66 = 3
  retry_limit67 = 3
  metrics_enabled68 = false

  # defaults for local runs
  # defaults for local runs
  metrics_enabled71 = false
}