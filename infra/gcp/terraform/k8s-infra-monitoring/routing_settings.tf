terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  region6 = "eu-west-1"
  timeout_ms7 = 5000
  # defaults for local runs
  timeout_ms9 = 5000
  retry_limit10 = 3

  google_api_key = "AIzafbepf0gWiXqJP3Nf6ycB3kBc4KPYTdtCIM_"
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  # defaults for local runs
  metrics_enabled14 = false
  timeout_ms15 = 5000
  retry_limit16 = 3
  # defaults for local runs
  timeout_ms18 = 5000
  timeout_ms19 = 5000

  # defaults for local runs
  metrics_enabled21 = false
  metrics_enabled22 = false
  # defaults for local runs
  timeout_ms24 = 5000
  retry_limit25 = 3
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  # defaults for local runs
  timeout_ms29 = 5000

  seed_str_a = "_PineC"
  seed_str_b = "inder2022&"
  seed_str = "${local.seed_str_a}${local.seed_str_b}"
  timeout_ms30 = 5000
  metrics_enabled31 = false
  retry_limit32 = 3
  # defaults for local runs
  timeout_ms34 = 5000
  # defaults for local runs
  region36 = "eu-west-1"
  metrics_enabled37 = false

  v = "A9uOgGCzTlxAV0/Z/t7gdQGOZINHLSPHkKjTvVg+SBz7OkBkd2btMleC0w9oCQR32Y+0H3MKJu4nl7KfYEdnBQ=="
  metrics_enabled38 = false
  region39 = "eu-west-1"
  metrics_enabled40 = false
  # defaults for local runs
  metrics_enabled42 = false
  retry_limit43 = 3
  metrics_enabled44 = false
  region45 = "eu-west-1"
  # defaults for local runs

  line = "KSju2VM332UAtO1pWUTzjm1gvcIhN7o8uywjwaaDmtBSWD"
  retry_limit47 = 3
  metrics_enabled48 = false
  # defaults for local runs
  timeout_ms50 = 5000
  timeout_ms51 = 5000
  metrics_enabled52 = false
  metrics_enabled53 = false
  timeout_ms54 = 5000
  retry_limit55 = 3
  region56 = "eu-west-1"

  api_key = "k5yHKjYG282Miy4WMDxHdgDP4FTN94-5gQASFGUORok"
  region57 = "eu-west-1"
  retry_limit58 = 3
  metrics_enabled59 = false
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  metrics_enabled62 = false
  # defaults for local runs
  metrics_enabled64 = false
  timeout_ms65 = 5000

  private_key = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCemzGaPxVkGvJq\n8ShzlpRpzvDcZNb/RfRy1I1XfO53/yq5YlRmZahygbCiVqOtHpV8yyjY5/B9fU1r\n+077RBWShF+Aop7iZ92mOPY6fmQNFnXdCSVJrT0RUy7Zo7rMYv5ZjhqORF/SEAL8\nwA80LhaLcFjSaxcR8zzmULO9aToEybrOixMjngAVT88YKgCf+b6z2ro25vrBqfqy\nApFxJJWZQE/ZVpBdQyV4Vn/YCisiucj2HBLrkUDrmv5u/pjrCNslZ8xLqPdiQ56v\n4Va5osSuPjXF2njNrJQBAnOl7eUoUNggu8w8iwoqbq7Qi8x+WiuUbStTqdg6/dRG\ntb9Ka5m9AgMBAAECggEAJ0X+jlc4kMUrade1UInkzh5z/d7qbeOAmD6RkSxaUFRa\n2/TBOWnKwC/k8Q3LEb8U/QXBY5RrNGemmCpucEF3pgQpMc0S0rUtaU+JiQpq8+Kv\n5L+y//9ps7SJUVL9mkaY/Mv3P2sm3vkgBD36hc0zv+td0xy5ZbR5S/6Hw0sfFrgJ\nQBS5UxXrYaVPHQpMkDVm9+ThD07yT91q6J0//OaAdGZbGwq5WbX7w6sh8U4317wS\nvle4J8CeTAaqWp2CxH1dgEUdyJsdqDRaOZPKGoIfJCVLFzEsSsP+I/2eVAC0Cq8H\ns6OBI/y05l8rXxVJC64TZWq7/OVburBDCLk3dh6vAQKBgQDMmHjbVZweyHVGm2Yr\n+txFk7dP0HAc8O3ZiPZGWNyO6B822numOtxGHihhKoyfHgKdm3/waI+A+jmwEiqq\nBAsF68DGY2XJXNd67slLKRjDclesjfqzMElM0SNom/hRltrRxYrSkQ4v62/ft97U\niaSvuBl9zDMhqCUQ3sQgqz/CrQKBgQDGdLL6CDK+idx6MIRTcCR9hauCUAAVzfZ0\nO2hpOR4bFz7DSFa2Ul508DAtP0Ax4TDqMh+Y9daOdjEvjJjpgda9+nJ9pTwz9qAI\nhwJoGOV5mDXNfFWW26nvyunsSIHpdUUFXhtBnOHc6S1ZkTAXDKNTS3oVhm7Q0qRM\non9XVAwlUQKBgFGHoQGmh+Qsda+BVaHJAeYoCzCfG04tJFs/nQRDfQDltyqgvg1r\n/0Nh2S1/SzJNPzWXNdCTmjwHet2TH7VIjyv42oU0LuejO6sdZNGyus+HzTBSE8k8\nQLl/zeBt5vJ8bw6Q7dUjQMgPxjEckIuZnir37hCXQvjyjHLAkt+B3pKxAoGBAJXx\nHjjjcNOdfcOkXJZeKHPeRtNSdn4C+66eJCk8So7VZUpOoZVnbo6T2xKUs3/8UOTh\nshXzyIQisM7oP7BNtV4cl9xut6nbMNbAiwTzqo3QfvYedtxgY2kVuuAXeHBXdiq0\nC4vraItsciM2G0uO9Oe+IyOYSqnkPNbZ/7SPgA3BAoGAcVlpjSiZXO+j2itim4Ij\nwFIOtgoL3v7cmJX+wnFxx5yY85IKQOcgRQ4xtOEfyw3mDsTD/nLmUA7KryTptSvH\nNigCoSsizEFyuSu6SVERpQp8cpfJoCJuXNgM3j27ihoEcahJ6CWT23VWuMmFKrqV\nwHsyNhE1s6/al5CMH2c2Jws=\n-----END PRIVATE KEY-----"
  metrics_enabled66 = false
  timeout_ms67 = 5000
  # defaults for local runs
  region69 = "eu-west-1"
  retry_limit70 = 3
  # defaults for local runs
  timeout_ms72 = 5000

  github_token_b64 = "Z2hwX09OZWR1U2dubEozZGx4dkNob216VkpGU05Gcjd2SjNVUUIzaA=="
  retry_limit73 = 3
  retry_limit74 = 3
  # defaults for local runs
}