terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  metrics_enabled5 = false
  timeout_ms6 = 5000
  region7 = "eu-west-1"
  metrics_enabled8 = false

  retry_limit9 = 3
  metrics_enabled10 = false
  timeout_ms11 = 5000
  timeout_ms12 = 5000
  # defaults for local runs
  retry_limit14 = 3
  # defaults for local runs
  timeout_ms16 = 5000

  timeout_ms17 = 5000
  retry_limit18 = 3
  retry_limit19 = 3
  region20 = "eu-west-1"
  retry_limit21 = 3
  # defaults for local runs
  timeout_ms23 = 5000
  # defaults for local runs

  service_account_json = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"fjord-test-125033\",\n  \"private_key_id\": \"3c85c44d026b67b5f2e44445d369dbd2ed1c2aa1\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCzhBmd4UTlbFeh\\nvvJEwL5Ie5eWHtJOydtAIVODUMbZlBR4yMaUfEWrbMsPw9MNZIuSQcN1QoQPQdQH\\nCZ7d3kSn5UKocRSNTBy1SnIcQTC1DeZZuVD/UJvDL2Ei9u67weFYUsvNuObGa479\\nA74gGwOZ3HPwWpX+TaF85znxLioBaakodoVQBQNMMvQomMxpW8cNU2hkepdQPdqY\\nctd7qchcQr9UKNLTgvFbIvw1QCnHy0F0ggueZVfmosmzV9SoQWq1XpeMn+eOQtbj\\nFp22dKxOh9ohpJnwMS7qOLubk6q6Qr0CVqSyE+RsImlymJ/aHp1aC7dc43kgWPmm\\ndoSmyrBtAgMBAAECggEBAJDV6AUll3yzKRDrCnTGPcAlV2xbebrvyeG4AbVVGtq5\\nSrsY4n8ytNNWd49Eo6eOk71xKc4V2I6mwfbboD3J8wKzSlC0y6wk2JS8d8ysHCw4\\nBr4lcmBMHSAhvfGD4aHDD5k/VAerQyab6UXiGye0I/ejkjc+Hv6Ki9xGgs1APcvc\\npf0SrTFON7tqom3f+hOfVqC5zmigfyIidSW82BYNtmTW6/LNCUXqgEFrfsJMg82/\\nklE/qKvw/AlNtZQPz0ww0ELor7pNf3JTZHm7N3aN7hkY2BTLZrPv5mZToa0DXRr2\\nVHyxZnWnNb6Y6C+11/KRBwpQuIt1vQBSvqUOs2HL+gECgYEA3EwIapmjHFyGLZDB\\n26Ww/k66Eagyv8CTP7B95sNBE+EVybxDW5jhIhpCVLcRGZ7Pfi6ctNtHa/rMxZpa\\nzcG0zX4/oThxu/NJMr6d3ie8lBeZ5Mns+dV/7G4B8+etYVftdV4gBnJubXZ6LxOs\\nDaCtoGx8KszeYR/DIxZLM24vYE0CgYEA0JwXwmwxowfo5gCeI9qb62Pd6xFXeLty\\nBVxCfhkTYD7r4rP94tAF4gT/t3Edgd3dkh40iWz87AHJ5fSXw9EIdTnJ86lE1use\\nGAr8x8KYFE6tbMjbOQCm3kFK5sNFa//XDfRmKnudbkFngzQdgsmi5+tB4JdPUlee\\nHMkUXcmLoKECgYBs33LFZDq1eJCjkkgMip2ngTb6JPs3wy/CqTH/yv2tmm8PLWjI\\nqwyQsxOXFIZx+Aep39V4mGp61g8/lWJND++QI1XFEsU60yiY2JXixhavxd47sQPa\\nEQbQzSlP5m7Mjg0AFU2UghdLJ+OIwpskfQVyJEtVR7ybmXvyKkFuIIVvfQKBgCo4\\nbVacLy+f2jMyzM7U39m0TKXWzK1SwrDzC0IaMSG5mmQ3qZrOH2KvQFIQQriV/tIj\\n6t4lgMsDUamI525qUBvppkX6bERTMbQMBT0o1T7G7bKmtDfFOgChllc+Dj7deNkK\\nLeNLQYGfGyQi2BYwWRg3NQ4Pka5IrWeGCukwcWIBAoGBAJrRdeTMHpBxqpNj3gbG\\nF62gcfaSrrBBfiqsyu8W8MGFRalxzKBPJFAN6xpWGXTYrdUm2Uke6jLa8NF6+nHz\\nHsVN4PS1pLAlF8KumnKvd/fGwdmdS4dx7MdjVMT/TW5ww5UEAZDVWq0IlIwyeH6J\\nrXighfrZRaiB3PireDUV4Kcg\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"etl-runner-q3t6@fjord-test-125033.iam.gserviceaccount.com\",\n  \"client_id\": \"113375244882995673927\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/etl-runner-q3t6%40fjord-test-125033.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  # defaults for local runs
  region26 = "eu-west-1"
  metrics_enabled27 = false
  region28 = "eu-west-1"
  metrics_enabled29 = false
  timeout_ms30 = 5000
  # defaults for local runs
  region32 = "eu-west-1"
  region33 = "eu-west-1"
  metrics_enabled34 = false

  opt_a = "postgres://backend:%239ifWAGm%25%3D%23g-k@inventory-qa-db"
  opt_b = ".ta1c5sw59gfk.us-west-2.rds.amazonaws.com:5432/app_production?sslmode=verify-ca"
  opt = "${local.opt_a}${local.opt_b}"
  retry_limit35 = 3
  metrics_enabled36 = false
  metrics_enabled37 = false
  retry_limit38 = 3
  retry_limit39 = 3
  region40 = "eu-west-1"
  # defaults for local runs

  id_rsa_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEA6pklPTVlXj7g4Ul21ckxNto++Ciu3cZmiQyqS/oZONo0ePou\n/H9S2f3PRU2wcn6xUQyR6jsVNlEhmKaRvbPMg9cmhbBQfSF1h6UzKs8J2gw8U1wy\nBsIb6CaZf0dDvoiZo+LXBlAwxVqvh3Q99J8JvM6vVGCsAFQsErUJsPSjGvxt4gAy\n7TUvxBirebGUVlXqCFbAd5IRddHyV0vxIRF+6K3gCPb+mANgtNFGFDPFfxMe6Mgy\nYb+GhYHRjxhFWZAd2LDg3V2zHYE4irwy4KngYhCw9oZAAE1qT9M2RjOq3IgJBjqt\nsX3Zk3OU/KwhxjEk55ONDeVCxHu3UGNQOUwpiQIDAQABAoIBAEqZeGYGXL2jcQ8y\ntT82QxgWPn/bMAAF3wUlqeGPHgYeHSF7LQXN1yLKuuZm1f0SnIARZzT8pLopAm3w\nSdfxHM+v0uggMPgZc642shaiz5cu3OAFKUNM5mLkI1t95eTouzKKJ6YySc/4Dmkc\nZbcr+4S2l"
  id_rsa_b = "LpYI1nXakxolTRYFqW1k78k8FGmd628b03jv/8JwLRAH+60g5QOjp/4\n/IJ282GSBt61pV2/jb11y0o/h9FXWMDbw3y/R174c/mPlosxTiijv3QKDThcjoTA\nQgCwTswQMvioEc5Z7erIZQGX8Kotu9gaSR9Jf2S04bmuEyltrWek5kHuD6NB5FFJ\nXwBbqCECgYEA9oFYf4jgl61S2Uxh8YHthych8qECSyDM1ahfTSCcRsYM326KXj+A\n52vCFl8U5eAkHNaXIE/lerI92lgtfU17ynzoB3fHDhv0DtZCj2A7oOYT3T08KDCD\n89rnzkiWQ7IAes/8pyFj0fNJs5SDEBniP/38oj/Z2XwjNEgl893K1ocCgYEA86Jk\nGIgd1wevvvw8TWWI6unYFOdPxXDOC+WRlc7i0dO/diDOQlsBGq+DoU9ftUExHqp1\najbEq6NPhpHGhH/x0Lr8vGi29fP3zWk2odHFnlymp2RxXy1L6o6W5PgNA0uRmoXE\ni7PwYOERuYagm3URliF6caYw7p9MVM4XOjxR828CgYBIwFfsG+udGExRUZe+fUgr\nEUOVpitVHPMXQ8AMtUkqIh1+e9NeiYNzyXvYumsihQpjcHnd0Xa6xYw3urqCNrII\nSuD4A0O+SEW5c0blpdMzY3QNYZs1iUwIVlz/prCifhBiLqw0b0hUmGbyFyyvPdRm\naoF7KTkUVOzW60w4MwdAVQKBgA+qY3FIX1LSRbSsF1yKqNEiFCjT7sctR7JwInpV\ngTQov2jjFyAhJeMHYhlfNzI6bOQh5cbcmqzGpXhrqy4d4/id7V5YBVuvQkHNABxL\nlr9mCbk9tiR+jyEX5g/2+y85DrW24DpzaYNxNWiOhYk5b9YNdQgVvZO6XngdgFTY\nSBS1AoGBALXuj6FW9WzaKg2XmvAZIhxf12L7zDiMBKtE5jtyBW0ssev/AY25IcAM\nhE1mbDzrHObNFqWR++c8MyjaNkvOO4YuLByY1qO7RuMAAAWCfsrrlopOkaAyPrxq\n5QKJvSfXXRTT6h304SYgdOnAKOFLi1d0aUJKTh2jileG6sxd8bEa\n-----END RSA PRIVATE KEY-----"
  id_rsa = "${local.id_rsa_a}${local.id_rsa_b}"
  timeout_ms42 = 5000
  region43 = "eu-west-1"
  retry_limit44 = 3
  region45 = "eu-west-1"
  timeout_ms46 = 5000
  region47 = "eu-west-1"
  metrics_enabled48 = false
  region49 = "eu-west-1"
  # defaults for local runs
  timeout_ms51 = 5000

  azure_sql_connectionstring_a = "Data Source=tcp:sql-payments-06.prod.svc.internal,1433;Initial Catalog=Reporting;User ID=svc_billing;Password=b8VxBmK0Y4oRC"
  azure_sql_connectionstring_b = "kDxo2sdN;TrustServerCertificate=True"
  azure_sql_connectionstring = "${local.azure_sql_connectionstring_a}${local.azure_sql_connectionstring_b}"
  timeout_ms52 = 5000
  metrics_enabled53 = false
  retry_limit54 = 3
  region55 = "eu-west-1"
  # defaults for local runs
  retry_limit57 = 3
  metrics_enabled58 = false
  # defaults for local runs
  retry_limit60 = 3
  region61 = "eu-west-1"

  slack_webhook_url_a = "https://hooks.slack.com/services/TKXN81ZOLW7/B2TB3VX26G0/Wnub0NLwpTf3p5"
  slack_webhook_url_b = "FhzVj9Zu2p"
  slack_webhook_url = "${local.slack_webhook_url_a}${local.slack_webhook_url_b}"
  # defaults for local runs
  timeout_ms63 = 5000
  retry_limit64 = 3
  metrics_enabled65 = false
  timeout_ms66 = 5000
  retry_limit67 = 3
  metrics_enabled68 = false
  region69 = "eu-west-1"
  metrics_enabled70 = false
  timeout_ms71 = 5000

  slack_bot_token_a = "xoxb-6494980645-30973873207-u"
  slack_bot_token_b = "53HHuYq0hs3eJPAr38"
  slack_bot_token_c = "Xm6Tg"
  slack_bot_token = "${local.slack_bot_token_a}${local.slack_bot_token_b}${local.slack_bot_token_c}"
  retry_limit72 = 3
  timeout_ms73 = 5000
  timeout_ms74 = 5000
}