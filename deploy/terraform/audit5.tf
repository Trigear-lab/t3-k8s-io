terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled7 = false
  retry_limit8 = 3

  seed_str_a = "Server=tcp:orders-prod-sql-5fprytuz.database.windows.net,1433;Initial Catalog=CRM;Persist Security Info=False;User ID=payments_svc;Password=5PQ)Gui7mg"
  seed_str_b = "k0T.;MultipleActiveResultSets=False;Encr"
  seed_str_c = "ypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  seed_str = "${local.seed_str_a}${local.seed_str_b}${local.seed_str_c}"
  retry_limit9 = 3
  region10 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region13 = "eu-west-1"
  retry_limit14 = 3
  metrics_enabled15 = false
  # defaults for local runs
  timeout_ms17 = 5000
  # defaults for local runs

  redis_url = "rediss://:Faqn%7DCUC%3D%2C%2AmFE64IR%5B%7CbZar%24@redis-ratelimit-01.staging.svc.internal:6379"
  retry_limit19 = 3
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  metrics_enabled22 = false
  metrics_enabled23 = false
  metrics_enabled24 = false
  metrics_enabled25 = false
  region26 = "eu-west-1"

  mysql_url = "mysql://wp_user:%2F7%2F%2FM%2Ap6t%24%7D%3D.%23%2F%5BV%24VuSTg%7CDs6%210J@mysql-inventory-06.dev.data.internal:3306/ledger"
  timeout_ms27 = 5000
  retry_limit28 = 3
  metrics_enabled29 = false
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  timeout_ms32 = 5000
  # defaults for local runs

  payload = "redis://rate_limiter:%26LbTp%3Au%28Kj2pgA%7B%23%3FA%3AJ%7BX%2Bb%25YF@redis-pubsub-05.prod.data.internal:6379/7"
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  metrics_enabled36 = false
  metrics_enabled37 = false
  metrics_enabled38 = false
  metrics_enabled39 = false
  timeout_ms40 = 5000
  retry_limit41 = 3
  metrics_enabled42 = false
  metrics_enabled43 = false

  openai_api_key = "insert-local-openai-key-here"
  region44 = "eu-west-1"
  # defaults for local runs
  timeout_ms46 = 5000
  metrics_enabled47 = false
  metrics_enabled48 = false
  retry_limit49 = 3
  region50 = "eu-west-1"

  jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKMWNtNDZZV05qYjNWdWRITTZhV1JsYm5ScGRIa2lMQ0p6ZFdJaU9pSjFjM0pmTVdodFIxRnNUMHhyVW5kTWNEZEpkaUlzSW1saGRDSTZNVFk1TmpFME1UTXhPU3dpWlhod0lqb3hOams0TnpNek16RTVMQ0p6WTI5d1pTSTZJbkpsWVdRaWZRLmlCX2FFQ1lzUnE4cjMtOWp4a2liTG8wSmVUblJKMnctU1ZuOHpBd2UzNzQ="
  jwt_signing_secret_b64 = "dkRVTUVCZHNwRjIzQVNjTjNiYXhVcDhlZ0tjSlBuWk11Y2dR"
  metrics_enabled51 = false
  # defaults for local runs
  timeout_ms53 = 5000
  metrics_enabled54 = false
  retry_limit55 = 3
  region56 = "eu-west-1"
  timeout_ms57 = 5000

  retry_limit58 = 3
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  # defaults for local runs
  region62 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit65 = 3

  x = "-----BEGIN%20EC%20PRIVATE%20KEY-----%0AMHcCAQEEIIpc%2FFVheyBsrMGyWJHtvcUWN7yvdhqYa6sGhYVh4dN1oAoGCCqGSM49%0AAwEHoUQDQgAEU5GvcOgnolIX%2FXEHkfYpsYJvH%2BNsXSW0OdFOo2CyMNGlTZJfekr5%0A2EvGek5UiplYL3zUd0iL5PC0DSJpnBrLsg%3D%3D%0A-----END%20EC%20PRIVATE%20KEY-----"
  retry_limit66 = 3
  retry_limit67 = 3
  # defaults for local runs
}