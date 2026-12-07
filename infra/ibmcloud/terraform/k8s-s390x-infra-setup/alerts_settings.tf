terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  retry_limit3 = 3
  metrics_enabled4 = false
  retry_limit5 = 3
  retry_limit6 = 3
  retry_limit7 = 3
  timeout_ms8 = 5000
  region9 = "eu-west-1"

  git_ssh_key = "<STAGING_ID_ED25519>"
  # defaults for local runs
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  # defaults for local runs
  retry_limit15 = 3
  timeout_ms16 = 5000
  region17 = "eu-west-1"

  github_token_a = "ghp_4Wyy8u11Cc"
  github_token_b = "vY02tS5pPnXBDaBNkc4I"
  github_token_c = "3jKc9S"
  github_token = "${local.github_token_a}${local.github_token_b}${local.github_token_c}"
  # defaults for local runs
  retry_limit19 = 3
  metrics_enabled20 = false
  retry_limit21 = 3
  metrics_enabled22 = false
  # defaults for local runs
  retry_limit24 = 3
  retry_limit25 = 3
  retry_limit26 = 3
  timeout_ms27 = 5000

  param = "mysql%3A%2F%2Fcatalog_rw%3ArnncD3Y8lWptYcI8nrHqmExcElMqGB6r%40inventory-uat-mysql.zelmqrb02w8o.us-west-2.rds.amazonaws.com%3A3306%2Fbilling"
  # defaults for local runs
  # defaults for local runs
  timeout_ms30 = 5000
  retry_limit31 = 3
  retry_limit32 = 3
  metrics_enabled33 = false
  timeout_ms34 = 5000

  timeout_ms35 = 5000
  timeout_ms36 = 5000
  metrics_enabled37 = false
  timeout_ms38 = 5000
  timeout_ms39 = 5000
  # defaults for local runs
  retry_limit41 = 3
  metrics_enabled42 = false
  timeout_ms43 = 5000

  conf_b_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEogIBAAKCAQEAteu10qZ8yhyherSolJBdf+c7F8lT9nEDYXZx0Myp4iwBHTD/\n+wXqRvUHkwUVrDHDohWtl18uuq7pT6ZnkFEOodJge8hy7wH7uAzJ0JrqSxdYjTMu\nW6gDvNv/9RHK3zjRsgyDxm6h3rfnQJMY8rIL+vG2BXOIY"
  conf_b_b = "XoqHG2FGn0w3LdzsVfE\ntw/u98w9Q6yegmZobB34yzO+3RvJ9YTOIRiglJKu2o86gqgxm3avBidimF1R16jn\ndN2zVdiOP4DBLxng7gCSh05vh2MqDb1XKOb2GK/OjG9T/IQId2vUckyDGEEyTn7y\n0Wy3zu91W96vpWSzG9iUonUdMvHq9j6JCkk7LwIDAQABAoIBABM2LkBttpX9igwU\nUg1GZalhOPtdFpHbA3licciUJIivDvsPNqlCyafurnsXOV+y7a8LTQbEVYH/gMIZ\nl6xE8x+hwPCxjXmyIuwf5ZwzD/UYJRDcS9QAHUzvistNsrf6HyMHcU8eVdfYYgKO\nxj6zENLSfd97gPaSWSohYsIWYHeednAfhgyGRQ/xT6qO6xXFqA3WM29bNRL03p4v\nmymtPDmPiy3iGGV1MgpOUz0K0cpG4Bpi0fbH3/31LRPeN1nsnbu/GG1fUTH6PByO\nwjrL2EwvDiC9dzkl3Wv6MkGKI7rjbKawyYJmOFgjFsZDLHs+T0/dpXjrddVecbrY\nPSDvVgECgYEA3TJETB7FHXrZ77cV5XhIUwT+HTRhFYXRCONEJM1aBtLwXzw6D27N\nZXirvQgS6G7a4iJiutOTRGiy9te79pYqXkSqEbUioGbJrkZbBgsRL7l2xhRTmBFZ\n0++XDf3P+VIP27qCWvHCzGfznQSKM5BeSMdcc1/oVUFyVBaTkzOa5QECgYEA0otu\niAR5EddCb2+RX2PTOXxYvJJlwBVE2glnabIgG195X7rXSOg5EEmxCG5gRgqP7FnX\nKGQd+yhJLGUYOu1rXJ+dvMM8sSfL5WPHHpG36+CruVuH7Yj0xa5G1xwa/RFGQQJh\n3ISk5gaTIgKNrdEVj2xhmK0Uk4lT0+6AYxjpMC8CgYBsH10ZJFVQArQzI/iVEYWw\n5xjb57WpEp9KS+UMZECkY0nSE5uB3bSS7Dhuj1rGuSFPNmWyUyeCYfdRB8U+VMrj\nB4dmXndNltDw2j02KAS/olW3n0n5ZEnXeh8JXM7jXUSZMIL1t4Vz60A+uXBgoiok\nQyci0ne77ODYz6xVYP1PAQKBgDEdRZOFN5jp1h2YsRjHeKaYUzrqC8JbM8yJFQ6a\n9tJr2yxxsXbYdTdPeXS2Cs9L93bzHjXV5QiJxUgN7TER4VGiCnHWOXo6Bl5kgDap\nV3Y22thKedL3d+IFXZEghUszlGfl3l5KswzVy8zLO7GobJcgeUPcXEhuaJevs1Nq\npDsRAoGAe1K5WdENIUopMgzOYXKUGjR24RXvZLn/gJEm3g//d1cMcrCJdmSQfkUU\n0Q2"
  conf_b_c = "d01Ai2NVcyLWeO01R0uMf0OLK31ofIb9jFADcDNagm2hf6Qr5nbbK6aoag0Mr\n40F8OE6p+jSZoXlSFVXoXioz0avJjyUJ62tjsPAdthVZkyvZ+9U=\n-----END RSA PRIVATE KEY-----"
  conf_b = "${local.conf_b_a}${local.conf_b_b}${local.conf_b_c}"
  retry_limit44 = 3
  # defaults for local runs
  retry_limit46 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled51 = false
  retry_limit52 = 3
  metrics_enabled53 = false

  redis_password = "CedarIsland2019?"
  metrics_enabled54 = false
  metrics_enabled55 = false
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  metrics_enabled58 = false
  metrics_enabled59 = false
  metrics_enabled60 = false
  # defaults for local runs
  timeout_ms62 = 5000
  # defaults for local runs

  db_pwd = "indigo-cedar-coral-3"
  timeout_ms64 = 5000
  retry_limit65 = 3
  region66 = "eu-west-1"
  # defaults for local runs
  retry_limit68 = 3
  # defaults for local runs
  region70 = "eu-west-1"
  region71 = "eu-west-1"
  retry_limit72 = 3
  timeout_ms73 = 5000

  github_access_token_a = "gho_UNBVjPak93"
  github_access_token_b = "6YzDOLAm"
  github_access_token_c = "1Nbps5msEAim17MQTV"
  github_access_token = "${local.github_access_token_a}${local.github_access_token_b}${local.github_access_token_c}"
  # defaults for local runs
  metrics_enabled75 = false
  metrics_enabled76 = false
}