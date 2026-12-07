terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit4 = 3
  # defaults for local runs
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  # defaults for local runs
  region9 = "eu-west-1"

  storage_connection_string_b64 = "RGVmYXVsdEVuZHBvaW50c1Byb3RvY29sPWh0dHBzO0FjY291bnROYW1lPXN0ZW1iZXJmaWxlc3Byb2QwNDc3NjtBY2NvdW50S2V5PXJOQXUwTXhkSWFzeTQraVJxSmpkZm8wR1g0Q2FxQ2xOWW4wREJkWEczUzY4V2hDTXJBR001bWFQRFFvRWdnVEVNMkg2U0tETXRxQlRPcW1JZCtWNjdnPT07RW5kcG9pbnRTdWZmaXg9Y29yZS53aW5kb3dzLm5ldA=="
  # defaults for local runs
  timeout_ms11 = 5000
  timeout_ms12 = 5000
  region13 = "eu-west-1"
  retry_limit14 = 3
  region15 = "eu-west-1"
  # defaults for local runs
  region17 = "eu-west-1"
  timeout_ms18 = 5000

  firebase_api_key = "AIzadXHBcMVU6L38Rt7Dq01lR6QIm10vQ0GaQ5k"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled24 = false
  # defaults for local runs

  service_account_json = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"heron-billing-738817\",\n  \"private_key_id\": \"b0c6766e46a86620a7482e9c299d704fb501c5fb\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDpxBgGjFydOY+l\\nEuiJOQjgSuJCMPOhmuB87shX08LIcR5BusEiXwaVLEgvD62BY44QIBJ/xSfW67rR\\n9L/Q9jdSgZd2uhuMBlOjdc2Fe1hhjUo4oZKOR93D6+6sjvm+FsGQuq39eq7EePYn\\nBg3nMbzH7wGnxg+UG6wEl2IsdrwN13spKdOhaA/QMYbLhwidOT0K82Mv2hAu/BzA\\noLcbX1rHbTdfaAEhZkegRVhiK5SWQGMUQj598Gu5MBGL/DXCFnvlHaIbFnVx5mcy\\naHqMDjlygKLrRFPR+/8pCg1dDeDhzAlUBxn5/X6Y5tSCJFIDrVZaGhOML9w//1G8\\nQtPcXNprAgMBAAECggEBAN5vEM1qUdXpJ53TWCD6fE+v8Ys6ORjU3jcCnu+zN+yy\\ndi/lHFEwSns3H5hoOpibulntqqyZVUdUFvghA0Q6hHmlhhIbFIswmfU36s/QhlCM\\nuMsaMvHfwEzk+r6HbWxLCvRELbq8OgAJeW+4exI6aX91FQYnmDs9+XiE842LjXU8\\new8c1VMB08ghw1mEd1YAef8JVJ113Xzl7ge+MHhe62FKaWo9dTdR9AkBqTFUh0dP\\nKwPU9RuLsdlft+zVP9V6PMlkzPM+WuK8hRdZIsoPkgp92OIYeGtHf4SYEt3D6GJ0\\nOlE03bYMNDVmHQFQ9NUrqYtvuTdH/zMuVRECiqihG4ECgYEA9XQk7sv2uM0qutCy\\nS8d2af411qaZJHButa0pe5MiABjssBuHsIlK/k8YP6V6OcyDhEOaPsZJc81P4i69\\npSPtIfTG4N0kHeHq09Or/AEfkamu6cDcavlEIf6Wv1Dzut9N1v52R9JIhcrDqGb8\\nR0NDehlGBDJGMe5ZUcZF+HPboqkCgYEA889kLpBQkaioGatjVQunobDecPRGKdYe\\nWnEMAQOxkKwdGxlJDH518rwNVG5GyADaMDeMihwUFC1a+WtxjHf1Uixd42Wjdtsg\\nbLMdEpRQtBdxQPc7scnoMfqRr38/7ILJOFJqkJ/M+EXvE2Dz/udLv/r4GdTuqdia\\nxFssl/iyVPMCgYBGKuiv91DVrZkshKKjtSat0EU10rRuzVFo0FLOh9YtbvKiuYwF\\ntIniv1uwPi79vPBP7D94+Jhg6W2PvErsnaOZlG8SM0Wy4TWPTrCYvv12V6qwGjko\\nv49xpGUV1h+G6XVII8BOcdfXn4plZuNxv9HXYsg4ROL6PSf9j4/LIdvE2QKBgQDn\\nPVZZS4r++6Wj4wftS4aMNsJjA2vgljJnuTyXYbdx7awVXaAI95BKzs0dvRHo89X9\\nUVI8U3E/ydy1H5Csl8HXVDkgSfAF9MMGFcOHMaBxjqJd6Z92end9n5e5iclJOqo6\\nfwCPduDiwQGFsbj5lMolpZTWezx5XvU7MvZSlRAevQKBgBXUcPKikEQRAkzCPPej\\nyfwCxpZiab7tA5GEAjxs7ypwEnrTpTWKoKLXg+HdS9XbB/9R4KubCwxa7YpYY0R8\\nzPlup+u0dGaRZiQRnnYIcLQ/sfic0FetUIExrb9fC8vJuztW4AIrlilQWsv0bfdr\\nW2VTaFtTuZaFMX9x0wwvC56v\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"cloud-run-sa@heron-billing-738817.iam.gserviceaccount.com\",\n  \"client_id\": \"129193081561509804897\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/cloud-run-sa%40heron-billing-738817.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  timeout_ms26 = 5000
  retry_limit27 = 3
  region28 = "eu-west-1"
  timeout_ms29 = 5000
  region30 = "eu-west-1"
  region31 = "eu-west-1"
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  metrics_enabled34 = false

  # defaults for local runs
  timeout_ms36 = 5000
  metrics_enabled37 = false
  timeout_ms38 = 5000
  region39 = "eu-west-1"
  metrics_enabled40 = false
  timeout_ms41 = 5000
  region42 = "eu-west-1"
  metrics_enabled43 = false
  region44 = "eu-west-1"

  connection_strings_default_connection = "Server=tcp:sql-inventory-06.dev.db.internal,1433;Database=Inventory;User Id=crm_app;Password=q6DWnFzq%n=KIfjrjT;TrustServerCertificate=True;"
  metrics_enabled45 = false
  # defaults for local runs
  retry_limit47 = 3
  timeout_ms48 = 5000
  metrics_enabled49 = false
  metrics_enabled50 = false
  retry_limit51 = 3
  retry_limit52 = 3

  sql_connection_string_a = "Server=sql-core-07.prod."
  sql_connection_string_b = "data.internal;Database=Analytics;User Id=reporting_ro;Password=P5h%[6Df"
  sql_connection_string_c = "?^.f~w3[P?v:|bbPi5"
  sql_connection_string = "${local.sql_connection_string_a}${local.sql_connection_string_b}${local.sql_connection_string_c}"
  timeout_ms53 = 5000
  timeout_ms54 = 5000
  metrics_enabled55 = false
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  retry_limit58 = 3
  region59 = "eu-west-1"
  timeout_ms60 = 5000
  timeout_ms61 = 5000
  region62 = "eu-west-1"

  atlas_uri_b64 = "bW9uZ29kYitzcnY6Ly9kYlVzZXI6SFY3ZEtlaTFHakI5QGNvcmUuNXp0OWEubW9uZ29kYi5uZXQvYW5hbHl0aWNzP3JldHJ5V3JpdGVzPXRydWUmdz1tYWpvcml0eSZhcHBOYW1lPXRlbGVtZXRyeS1hcGk="
  timeout_ms63 = 5000
  metrics_enabled64 = false
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  # defaults for local runs
  retry_limit68 = 3
  metrics_enabled69 = false

  result = "${var.PROD_SIGNING_KEY_DEFAULT}"
  # defaults for local runs
  retry_limit71 = 3
  metrics_enabled72 = false
}