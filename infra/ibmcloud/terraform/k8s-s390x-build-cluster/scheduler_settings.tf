terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  metrics_enabled3 = false
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  retry_limit6 = 3
  metrics_enabled7 = false

  blob_sas_a = "sv=2023-05-03&ss=b&srt=sco&sp=r&se=2023-05-26T14:22:39"
  blob_sas_b = "Z&st=2023-05-26T06:21:40Z&spr=https&sig=5FF63AMQ0UHwDAD4fw9FR3qbNTKmEfRfyLlc1xqO5dM%3D"
  blob_sas = "${local.blob_sas_a}${local.blob_sas_b}"
  # defaults for local runs
  retry_limit9 = 3
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  retry_limit12 = 3
  retry_limit13 = 3
  timeout_ms14 = 5000
  # defaults for local runs
  region16 = "eu-west-1"
  retry_limit17 = 3

  client_secret = "Pj27Q~M7Tpp.tFf5pquHnn5T_XfX_kp_i_kMttw3"
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  metrics_enabled20 = false
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  # defaults for local runs
  retry_limit24 = 3

  user_password = "dmxYoVSx!x$e_iY=mohe_ReU"
  # defaults for local runs
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  timeout_ms28 = 5000
  retry_limit29 = 3
  metrics_enabled30 = false
  # defaults for local runs

  api_key_b64 = "NmYxNDYyNTFiZmNlN2Q1NDcwYjFhMmYxYTdlZjhhMGE="
  metrics_enabled32 = false
  metrics_enabled33 = false
  retry_limit34 = 3
  retry_limit35 = 3
  # defaults for local runs
  metrics_enabled37 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  legacy_api_key = "sZ1bGVnJStsp3Q8YdP4gRvH9X_cC1wQTqKd8LFo1kcY"
  timeout_ms41 = 5000
  region42 = "eu-west-1"
  retry_limit43 = 3
  # defaults for local runs
  timeout_ms45 = 5000
  # defaults for local runs
  timeout_ms47 = 5000
  timeout_ms48 = 5000

  metrics_enabled49 = false
  # defaults for local runs
  region51 = "eu-west-1"
  metrics_enabled52 = false
  retry_limit53 = 3
  timeout_ms54 = 5000
  timeout_ms55 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms58 = 5000

  private_key = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEowIBAAKCAQEAxzwzMfPXVtW3BoYMaPcI%2F0ExdmbDRFTXDZwdY6eO8%2FaOPTtW%0AGlsQMPfQOHluw%2FLLTnbGh8RKvqlIvkiYv97srpEbyyNdX%2FflOpQeo7oKnxEvHwkH%0ArdG6QBiHH3ie9KPDYdGkMyD4iv4Q9TBRCcQZCqWpqDIlzjwJnGMyzpLxFZeylCtz%0AR8j2bQYX%2FkFazXjHUpUSBhHCQZAURIJHJiQZ90Wa9qOmbsa5kuyvE0u2ozJpXcUS%0AkrMn8dJ78Fie%2B9bal8ijMNkMgVTWNtzgVY3UQ2CPf2wLuf%2FQwx9jw%2BAApuryott2%0AbedoXc54zHeatmcGu%2Fh6ocrSuhej7dbzz00flQIDAQABAoIBAQCjF5SQ%2F5r3als4%0A6%2BKcyhyDV0q2MckG1qx0Z6dnPHK5IsutNDV3vbOzYikBEeaqYMYspO4%2FlV%2FaU5lI%0AqwTfjA0TmZW25Gw7cyIiob2zKUgojliUfz%2FZ%2BiUM8wcprAPzH1uBZ6uSbxsGLJSV%0AIcg0xmH5ZUNMfECWYm87pbihgYf4s5KERl7JNLLZJ3lvO%2BeTSZdfJxlcnUnAS3NO%0AqCyqRRmjS6JUjQ%2BFT83mSrKTuo3Yazk3xFy1%2Bu3Iqis1tfoADmpS5EJQ44cu8cY1%0A4Rd8spLmDDHJbPB5t9u6Avy2HosC%2FSM9UU6jo%2BDgq61GDj29vyFoU7DWO1cTXDmE%0Az6OWTFDBAoGBAPRrSZXNYTgIuquEX0P5m5FyEb1YJj%2BocJnSW7Fk5WE9bBhZqj%2FW%0A%2F7rjUE3HBssBOsMGUZjF%2FostBJiqTWjG2vJ2qXD4OTWSFMjzeuAp%2ByCeDQCvaOaM%0AKb1uFhzEw854ZfEgBq2E7ydCV%2Fr6iKl7ubEFSxOmh5qmvYil%2BVUaKonvAoGBANCs%0A2SWN25W1LQY2SdDRpPdhoJu%2BOh6rCk%2FyhA8jkyVBRMEkf1%2FwbB%2Bjz9%2Bp9rsi9G9u%0AmLaGRlh%2BwPdapwrjU4GpfShY9%2Fwa4R%2FurSQkMguPMHndr1ewz%2FEK1KPyYeXTKqeZ%0ABvc7CJJSTFs5trsd1PbaFEcYrOZPuo0JXjqVwYK7AoGACnI%2FbeCeRBfTaps4ux4C%0A8R9v9Ki80cGwNlLQSm%2BmghZu9Ud3yEy3F1S5zOkxuCFwUn%2BFo0LrEyW0aZX1wwGk%0Av%2FIkYciqIUkCDGijmssQiZ9XrOzSTfA1pHv9A%2FPA7qUkrj6RKn9g%2FUuPmRF2H9BC%0A6nbwc4GNkCWKOjnlwyZgJQ8CgYBpzcoIBYY5wPQEO1BwBWv8Vk7FyMzVMen3oUIe%0AHu6DrDU9LNE8hr17yWYjxJyqQ83mFhBuM2TFh%2Fc1M4yQs7RqgNJJu9p4w%2FQzaaP2%0AODf7rm1ozOMTtj2ovNIWElZa3he5hJiIkDEHZ5z5gCjLdRO%2B2dIAPl2kJPa0ffR%2B%0ABeJo8wKBgGcNUosu8t9fr%2BWZDYSLI36TSGBe3fKXI8CIFjWrZRKZ171RyYMq0VWs%0AOMWvjA5%2BseDFPii8ePqoqqb83kidHPaQosPwORp5z0ZtNul513JU7SW2dKWrcyoc%0ATobkjc83yCAvkL3406pc%2BYbs2W3IbyPyn%2Fql2AnrBYMzK70%2Fvsd0%0A-----END%20RSA%20PRIVATE%20KEY-----"
  region59 = "eu-west-1"
  region60 = "eu-west-1"
  metrics_enabled61 = false
  # defaults for local runs
  metrics_enabled63 = false
  metrics_enabled64 = false
  timeout_ms65 = 5000

  session_redis_url = "rediss%3A%2F%2F%3AJ5A44YoFNo0UW8FpVKupy%40redis-queue-03.uat.svc.internal%3A6379"
  metrics_enabled66 = false
  retry_limit67 = 3
  timeout_ms68 = 5000
}