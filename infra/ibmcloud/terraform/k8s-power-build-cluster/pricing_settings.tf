terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  timeout_ms3 = 5000
  # defaults for local runs
  metrics_enabled5 = false
  metrics_enabled6 = false
  retry_limit7 = 3

  jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKMWNtNDZZbWxzYkdsdVp6cHBaR1Z1ZEdsMGVTSXNJbk4xWWlJNklqTTBNakU0TXpReklpd2lZWFZrSWpvaVltbHNiR2x1WnkxelpYSjJhV05sSWl3aWFXRjBJam94TnpZNU16azRNell6TENKbGVIQWlPakUzTnpFNU9UQXpOak45LmxRcmxVaTNxWGhxQWdHYzU0ZEJqTHh3Z0pHaG5lMjVGNDlvd1IycEowT2M="
  jwt_signing_secret_b64 = "UUJ4a1NzT2x6UGxud0xVOTRJZUhTMmlJQlkzN0Qxc28wMEJkSA=="
  metrics_enabled8 = false
  region9 = "eu-west-1"
  retry_limit10 = 3
  region11 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit14 = 3
  retry_limit15 = 3

  slot = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"tundra-staging-264796\",\n  \"private_key_id\": \"d27b84d4cbd3a560cc33d2b4802e768cf662fbe9d\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDDRkQ6MQ9T8vQW\\ngPKU+LWcGWcOCCRbUQl8fCt+uzws2AhtS+/GCPaFSglHoAWghwGCviTyLcoyRM6m\\nU2GGAqCvtreTHnEmKfAZlX7smqHEL6wuVhVgAfZRnwkCdITHYnRm0azjp7MGTwCm\\n4af1LDc2LqUlGE5Mz1TaYs4PA+pk6Q5O1vhsitdotT6UV9zezc1hmf5zT9ytG3Pl\\nZ565XlnLodRTSQb0wjfPM8IJXQBCLmy2PDzFkTUF7GTg6yTNygLoWP5TrAFfDEL/\\nKDz4b/PxkbvISh/YWUOW1LtYNz09VQ13q/+a6OnDx+72XX5LSCo3odHCmr24vOD/\\nUpwpKkgrAgMBAAECggEAS3bpQQ/am5fFqri0hsvC64uJnwuYeU3M+7XE3VogfDgU\\nsaBqDj9CfepJwctewVXLSKqQ/qKhhGHA9tg8VRzI2n8jXJCkK5qDdm+muGtd3sKJ\\nqPKNmifH+G0cfz1mXuN2lpGrXeNeNS7s0pFcZkxrHd5S5g4JnHd3lFogxf6+Y7Zc\\ngac1+NC9bdn/MMiUhJW1RVT9y2IQ2uL/ggSh+rccW1x7Felkwhh7apz62stO9c7U\\nwgf6tSDurKBKm8BJaZcHZLscchewEZnr4FttouqQo2SJ7fikgUTENm4RpcLZ9aDI\\npl1rntAy9oCnHKl7H8nG+QN55Bp846+YnKO0CUfNSQKBgQDjalePuJyRuPjoucLv\\niXP5PfN8RmNDjsnoRO2ZhVAh1kZnO663Xd8nK3ehWqpPDT2C2Edcya2HaCUB3sr+\\nkGIR7ySwvToNvCC3XiRt9nD6y15tOKZObSH4IoTHwuYC36C3e+3seouBQa+6xqob\\nQa8PvOAQOjbSDkB+bkZ0dVNGLwKBgQDb0bXNhIczWuWN9ExcNtVL+hB3mVToeaTW\\n+FzJ4ybhgHEkrQ/T0Id+TExpYUK14rIy98tyHHXWvUE+cBlyPdinR60US28RwTQA\\n2zZjWKNPaNbblwXecERjuzSb8LojutcYADrI5w43SUhUuFogi7TfODui/cSsIwGa\\nSdhTW7OaxQKBgG8plSGQqR/mHe2MmAgE1Wa47KMLuQvV6UYbI1VOwAu6NPHTT6Uc\\nQq9f5Ps/WU6I909VLxThFGzC8IwIfouOwhFoJzQpWw5JrmhToVULCNDexgp3jXt6\\nhwdGwEbxMwOmkmX+Mx/MCxMkq6SN5aqrIcp8lb345sEo7Eeg2dmlXA5LAoGBAMqz\\n/aRA+7PdtCVNDEVUwyhGtnyzRlsCIYGikV4SO75ihPM/K4M1nlxW23epmqzDGXRq\\nkI7vs7KL3uhG0xBH+8t2CyLV1NxYfy3y95pxGFeX49mm0GCowkf9T6wlNmDQYJzf\\nSVYNy0wsJakKPwIYEnhtEIFi5cOenFG8muFzhJHJAoGBAIAxb+DxxqaFX0oP+G4m\\n10Zr7f4wV6sF9k5SXCBuDvvsjtkCg90CYh0yp7RKG+NJVqHVCtiv64V4wGqBrrsc\\nmYr+P0KdPlDnUWKntLEx3T9U2zqRf8GPxISV0SgzQvV0reRmQ3fNF4N3CAgLYoBO\\nyiqeB3i7XIvzCTEvzSBHdMfy\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"pubsub-worker@tundra-staging-264796.iam.gserviceaccount.com\",\n  \"client_id\": \"126647831370943987232\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker%40tundra-staging-264796.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  metrics_enabled16 = false
  metrics_enabled17 = false
  timeout_ms18 = 5000
  timeout_ms19 = 5000
  # defaults for local runs
  region21 = "eu-west-1"
  metrics_enabled22 = false
  retry_limit23 = 3
  region24 = "eu-west-1"
  metrics_enabled25 = false

  api_key = "bc2809e5ec9338101abc73ede0ac8428ef8bab07"
  metrics_enabled26 = false
  # defaults for local runs
  metrics_enabled28 = false
  # defaults for local runs
  timeout_ms30 = 5000
  retry_limit31 = 3
  region32 = "eu-west-1"
  retry_limit33 = 3
  timeout_ms34 = 5000
  # defaults for local runs

  seed_str = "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"
  retry_limit36 = 3
  timeout_ms37 = 5000
  # defaults for local runs
  timeout_ms39 = 5000
  retry_limit40 = 3
  retry_limit41 = 3
  metrics_enabled42 = false

  buf = "ZinniaBasalt674%"
  metrics_enabled43 = false
  metrics_enabled44 = false
  retry_limit45 = 3
  # defaults for local runs
  region47 = "eu-west-1"
  region48 = "eu-west-1"
  region49 = "eu-west-1"
  metrics_enabled50 = false

  internal_api_key = "347ba6b08f3d21bc1ac17234f2a324699ba2e89c"
  timeout_ms51 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit54 = 3
  # defaults for local runs
  timeout_ms56 = 5000
  metrics_enabled57 = false
  # defaults for local runs
  retry_limit59 = 3

  anthropic_api_key = "sk-ant-api03-dyVYggbnm0eKsLEw2b5NDUK4oYfdBRcgU8e1cFmgrFkCgwPOd7N9SYYuj9gLBoPlI2HlzkNqoYl2-KtQDuL2mlw6uklMFAA"
  # defaults for local runs
  retry_limit61 = 3
  retry_limit62 = 3
  metrics_enabled63 = false
  metrics_enabled64 = false
  retry_limit65 = 3
  timeout_ms66 = 5000
  metrics_enabled67 = false

  region68 = "eu-west-1"
  metrics_enabled69 = false
  # defaults for local runs
}