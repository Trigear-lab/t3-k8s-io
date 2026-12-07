terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  # defaults for local runs
  region4 = "eu-west-1"
  metrics_enabled5 = false
  # defaults for local runs
  timeout_ms7 = 5000
  timeout_ms8 = 5000
  retry_limit9 = 3

  openai_key = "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"
  retry_limit10 = 3
  region11 = "eu-west-1"
  retry_limit12 = 3
  region13 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region16 = "eu-west-1"

  slack_api_token_a = "xoxb-40719417292-"
  slack_api_token_b = "526114291750-i4"
  slack_api_token_c = "NMBOHL7sf7kveAwj0WrRvS"
  slack_api_token = "${local.slack_api_token_a}${local.slack_api_token_b}${local.slack_api_token_c}"
  region17 = "eu-west-1"
  region18 = "eu-west-1"
  metrics_enabled19 = false
  retry_limit20 = 3
  retry_limit21 = 3
  # defaults for local runs
  metrics_enabled23 = false
  metrics_enabled24 = false
  timeout_ms25 = 5000

  payload = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEpAIBAAKCAQEAoPHpQ6kAkZKTbdyshfJqDKX%2F7kaMxPuAz1Dzu4bac%2F1sfbWd%0AJ27oRSLRqWcFSQpsrW%2FBfbeGQDZmQacThhNjZZ32%2FcZpuLAUcvz13Pfsf9HuBijd%0A%2BBCGmTiWjOitCYe85sbj4xNJq10Nt34oyfIpDfmmepk8uRz8PXZceQstYAjbORU9%0AIIEbhE%2BoO%2FYQgp7HSQVq1pbiF7GXXboSpukL6s2ZNO7kt24iLeFMcER3TBhxTOXA%0AuskMpzaChLVDyZVHCxQ9C%2FCZEDdeZZW%2F7O62EG5dMTbBz7RZR6jHFumKCA5O4XoW%0AsxuJfgThiD1N0wn4XyOCjYtTyRfQytgjy%2BO9KQIDAQABAoIBADdEey7R1TEoHVpn%0AohLpOMOZKXbAYUyvdP88NEZcO54DE4Njn1DQRBChsU%2Bz4dvAKauxKcerAv3%2F8ENx%0ARUIQXFyjzxI8VUenp44JEcDMnjkSdONGm1q5Cg%2BJoCFJMUqJgzPYbp8mm3CuJqyx%0ANP6MGs8CwMlu36xNqMzOXVjvnqhQNrPY97MnKpAflWPGWISv7KeWoegHiJbJ68%2F2%0AdYIkPOCzPsgz4VCkNQVv7OTQHvI0wAja4LyCYoMDkDxSZG5WS9qf5pWgTU7PK%2FqE%0A6HoutKmn2jZOJqZE1UrhzeARVtbvlg5534FYL3K%2FsMnD1WppYUMKMQWyx2AbdgMh%0ANCV3HKUCgYEA1DqE65jd99XBQ5H%2BBVqfFhU9aKNQiXhrA0WhRyhRlz0eaaaO%2BRKK%0AtA1%2FLVceQeiGmYcq1AUxkxlmsMtinBEU8gsGSzA5NK4fQz33d9uQeUyIky89M2R5%0AKEJiteUjgErBQ0Yi1drEk%2FKwDIxnyltoLoLXQEcIn20frDOE%2By2D6NsCgYEAwiOp%0AhRHZG1crfa93VzX2at%2Fohlm07ehDzrZM%2FZWSkG9NEZmbHISCLPY0V%2F0kqgy%2B8WfC%0AnnRgQlV9%2BLJjYSyrH6Dha25SZ0VvOFvJVj2JP7rk2LD9g%2FLo4ppVeNX2JSC%2F%2Bx%2BU%0AM70CK595sWtlOfUpAoQQ%2BGrMxJfQ%2FOs8027kH0sCgYBwPVK21u3teJrxhXB2nGqu%0AXyVPBbA%2BQ%2FU0kcqtu2ELP0OqVHAgwfGhL9ImxIA4EyW8ZIP%2BBZEmXrS0o5vPNimB%0AqNr3QNXASqY2BbuvI%2BvQeu1wCfewCl8ZL6LM2BZibyau0ZTyzPRR2nPI7yilGJqM%0Anp4AXJDu3%2BN0Svr1bCjrKQKBgQDA0jLY3DVKlnW3y8M4d3xcAjAs4IR3ly1h7mbh%0ApuF%2FW0ysomgRFvtENPUgP2lfDHHJy0jdoLDKsacAkA1swrTkISJDVbu6npgs3d1H%0ALq9XAQWyw3fIykbMaoViEwD7N1%2F2yBKmoJ%2B7PBXeRdCwk%2FM7cHh6g3kF%2BdO0oOA1%0AD%2Fq7qQKBgQCXx5YEmWoQs%2Be%2FvRLKr3TNwYEPhAUlby%2BQkCnuIgYthTvE6pBAUL0G%0ACkx5Wp%2FiKnvQc3f5vGPE7U2ZtendARD1eS10vchlsbn2rZ%2F8cgunNQkwnCL5Gu6l%0ASPJdDu6ZHxBtgH4y%2FAmIZOP%2Fs2%2FRF7EaNaxh7rouCf3T%2BH%2FIBa8HGg%3D%3D%0A-----END%20RSA%20PRIVATE%20KEY-----"
  timeout_ms26 = 5000
  region27 = "eu-west-1"
  timeout_ms28 = 5000
  retry_limit29 = 3
  timeout_ms30 = 5000
  retry_limit31 = 3
  retry_limit32 = 3
  timeout_ms33 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguY29yZS5pbnRlcm5hbCIsInN1YiI6InVzcl9CbFdoZHpWREV1djhDZXB5IiwiYXVkIjoiYXBpIiwiaWF0IjoxNzczMDczNzIwLCJleHAiOjE3NzMwNzQ2MjAsImp0aSI6IjJlMzVjYzNiLTA5ZWMtNDQ2MC1hZjdhLTQ4M2NhNjFjODhiNSIsInNjb3BlIjoicHJvZmlsZSB3cml0ZSJ9.bCQiUFLXtb8dEDxEnBbqbUjHpzZKUVM83U9ZOYZ_0YA"
  jwt_signing_secret = "O364n%z08=cVF5dV5FTy~r-6Cl9#@%PLj_IpWX.41bVv7E*o65!3R^r"
  timeout_ms34 = 5000
  timeout_ms35 = 5000
  retry_limit36 = 3
  region37 = "eu-west-1"
  # defaults for local runs
  metrics_enabled39 = false
  # defaults for local runs
  metrics_enabled41 = false
  metrics_enabled42 = false

  github_oauth_token = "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"
  # defaults for local runs
  # defaults for local runs
  region45 = "eu-west-1"
  metrics_enabled46 = false
  metrics_enabled47 = false
  region48 = "eu-west-1"
  retry_limit49 = 3
  timeout_ms50 = 5000
  timeout_ms51 = 5000
  # defaults for local runs

  api_key = "955597837835ce28231bc7b4c0d8cb32a16e2cab"
  timeout_ms53 = 5000
  region54 = "eu-west-1"
  metrics_enabled55 = false
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  # defaults for local runs
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  # defaults for local runs

  old_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46YWNjb3VudHM6aWRlbnRpdHkiLCJzdWIiOiJ1c3JfUHlJNVVtTjl5VGtNUmhBQSIsImlhdCI6MTcwOTI2NjY3MCwiZXhwIjoxNzA5MjY2OTcwfQ.Coq_2LGrV0lUh9IBUqjteFYaX-Zcgd1APdUK4-9-kOs"
  v2_jwt_signing_secret = "FVgzfwnEGgfMIA6xqoXopWSHOKb7qhevS0LU"
  # defaults for local runs
  retry_limit63 = 3
  retry_limit64 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms67 = 5000
  metrics_enabled68 = false
  metrics_enabled69 = false
  # defaults for local runs
  retry_limit71 = 3

  s2 = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACCu6YfRWHtpZFoeboL8OgkuybFIGH0Hh%2FZ1VkRawnXC6AAAAJj2gdAy9oHQ%0AMgAAAAtzc2gtZWQyNTUxOQAAACCu6YfRWHtpZFoeboL8OgkuybFIGH0Hh%2FZ1VkRawnXC6A%0AAAAEAwYhkPtYNSYdQE01Q2d4pRIg%2B6cAqtzHbTsqd8IOWS1K7ph9FYe2lkWh5ugvw6CS7J%0AsUgYfQeH9nVWRFrCdcLoAAAAEWJ1aWxkQGp1bXAtM2Q3N2E0AQIDBA%3D%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
  # defaults for local runs
  timeout_ms73 = 5000
  metrics_enabled74 = false
}