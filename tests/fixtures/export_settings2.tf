terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  retry_limit4 = 3
  # defaults for local runs
  timeout_ms6 = 5000
  timeout_ms7 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms10 = 5000

  account_key = "ETdCjtJ5CZovGEUiYjBAHsqJUf5CJmDRJQSW09VhwAIW/PAyKoempkYdYPxa7POutou9PKgLuxpufnRIGMNT7w=="
  retry_limit11 = 3
  # defaults for local runs
  timeout_ms13 = 5000
  metrics_enabled14 = false
  timeout_ms15 = 5000
  timeout_ms16 = 5000
  # defaults for local runs
  metrics_enabled18 = false
  metrics_enabled19 = false

  github_pat = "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"
  retry_limit20 = 3
  timeout_ms21 = 5000
  metrics_enabled22 = false
  retry_limit23 = 3
  region24 = "eu-west-1"
  retry_limit25 = 3
  timeout_ms26 = 5000

  private_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDIBDIb35+BsKfA\ncJaAAzmCfLMm6iPMz1wKz5Npq4vYjWONn8JgBGbZRr8zZnFKxjsnkha6Fct616tF\naif/SlqTkut9btZnvfml/NW9eArvabsgIF+zIeaQJM+JSgZXmp4zKmhzeCE3Oa6a\nUZ6zU7Uh58BFcu+yIJNoCs6fytwESmy4vfJl1AbWIcyNQEhARcWAJRVlE2aevOam\nMad+Gx3WOvjsgJyIz7ZZL5iCsIfdqA4hX9wJkRGDBLYU"
  private_key_b = "ZzkZLZBjQYHVjpbYwIba\nDfwnf/T2PGSC5cD6Kj1itupUdq11nQAlh0eVg/DtK9+u2B1x5BUXosW3tcJjzRSp\nSETraVEPAgMBAAECggEBAKk8w5lKEZCOhKIToYQXNmXuVTesDTaSjXKoSDa069MD\nbyS59KGBl/RoJAe9ukZmjE7jEU/KeS0rpsNJGyarJxCO06qCSe/lkoKb984k8Du6\n3pZETjUnjgqQ2vlzJQKi1RC95TsufgxYRiBUx088mJpjmRAqPB4f6hmyazpRTvBg\n+LZwQPLNI14fK6ZNDM+VKCteMx0a4b/WxklrztbhFY1yljT7ob440OVB45QF8Km5\n85g7uLbZBd+PVlzE19446vzGw3Y6eIcQF/Hk5QrM1osuuZdAm0KMifJnggx0cmWd\nyHLirMm4Z8U4i3zg80ReIiYpuAgFS0bEHvwFKBxj0eECgYEA88vE3np2QTklFv9a\nRZHxuWQHnyWD0hNNc30ZJ7fJIWzq7YOMLERchcp5w7359hDKmfzGR9E9z5sdUN+q\nVqhCmtLE4ymOIDUrHTfuKr+G+tl2ySKz3xFoWQj6rXAE1PBF597uaVJiTLdjZQdp\nOAZP+zcuX+g/cVBkIZH2Fy0sWSUCgYEA0gdk2cXjZ0WOLfLVLFaajaGBbXrdpKKE\nFeK/V4+WDRye+L4O3rAiYnso8mqp9CwjxIkiX7VHi+Ex6rx4Pe2Uu+LNUSUwIYnk\n3Bjzq3DKdDGdWLioRw2/Hqdl+qdKdlNLnh4HzCnO9dxw7THWRUE/PHtCYWhIvqx7\nHMmh0uGVTSMCgYBkiEWhfJxhHwB1cE04XQtx6JbgAKdQLJeGpTKHV1lASFrEILff\n1TzWCv2VQzTdTGVPhJX7LYSwpIU9QU5Lt8znbTy1dABgtawWu2aiCCLQNHawUHgd\n517BQFumw4eqi344NIzZr5hLjGAXXCv+Z1P6AvJDqFDpGD6CPV9ehUlBZQKBgF+/\neS2CdnIdFn1CCAbHkHvi1fNIIQUuBZNIpLxRPDHMC3kQhAznNTW6OeeR"
  private_key_c = "0tr6yG+P\nqPkC1pQhXLVLqHFq/vRMqBdHIdMYXxor0eIlcFZaTAYnYKfLz4Y1AFutqleZD48M\n17culCgnj9/CaZF29lInSxLHDOrIDPQJw9k0d/ELAoGBAKFoiyGJUupt+gV1+qk5\nkNSAWy744KO0Omx+SXtvIV8q4ggiNNe1YivSo4CD3Ek/mQb8SOylQR79sVLOIdGk\nJ7vLZbyiwfYOlZB6oO4vgGYZinCxipIDap8v4PyR2/33JT4ScAzJ2JWQdjJmE4zU\nT1Jhd7dX7Ihckk/3VEf8UXu0\n-----END PRIVATE KEY-----"
  private_key = "${local.private_key_a}${local.private_key_b}${local.private_key_c}"
  timeout_ms27 = 5000
  metrics_enabled28 = false
  metrics_enabled29 = false
  timeout_ms30 = 5000
  timeout_ms31 = 5000
  metrics_enabled32 = false
  retry_limit33 = 3

  timeout_ms34 = 5000
  retry_limit35 = 3
  metrics_enabled36 = false
  timeout_ms37 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit40 = 3
  metrics_enabled41 = false

  mongo_uri = "mongodb+srv://events_writer:ng313wRkSorJZmbaS@main.6bmad.mongodb.net/?retryWrites=true&w=majority&appName=Main"
  region42 = "eu-west-1"
  timeout_ms43 = 5000
  # defaults for local runs
  metrics_enabled45 = false
  metrics_enabled46 = false
  metrics_enabled47 = false
  # defaults for local runs
  region49 = "eu-west-1"
  # defaults for local runs

  jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKb2RIUndjem92TDJsa0xuQnZjblJoYkM1cGJuUmxjbTVoYkM5dllYVjBhRElpTENKemRXSWlPaUl4TVRneE16UTNNeUlzSW1saGRDSTZNVGMxTURnNE1qVTBNU3dpWlhod0lqb3hOelV3T1RZNE9UUXhmUS5HdV9NZk14cnl1RU1HWVgwei0wQlhWM3YyVFduOGdrWTZKRWdnYXdlOFBr"
  jwt_signing_secret_b64 = "QlNQZnYwJn5BemtOWXAtTmgtdXQ1JXFwblM4cVE1R1VnZH4lOTE="
  # defaults for local runs
  region52 = "eu-west-1"
  region53 = "eu-west-1"
  retry_limit54 = 3
  retry_limit55 = 3
  retry_limit56 = 3
  timeout_ms57 = 5000

  integration_key = "C723B1B5F4397625D8AFCF1BB5E7D6F4599324C3CA7DE9A48C9FAD58012B0C85"
  retry_limit58 = 3
  metrics_enabled59 = false
  retry_limit60 = 3
  # defaults for local runs
  retry_limit62 = 3
  timeout_ms63 = 5000
  timeout_ms64 = 5000

  content = "a8f129577bb5c9e89d7652e5c35446805005a9f79412484c6eef477ad95ee292"
  metrics_enabled65 = false
  retry_limit66 = 3
  region67 = "eu-west-1"
}