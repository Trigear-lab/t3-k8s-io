terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  metrics_enabled2 = false
  retry_limit3 = 3
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  metrics_enabled7 = false

  openai_api_key = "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"
  retry_limit8 = 3
  region9 = "eu-west-1"
  timeout_ms10 = 5000
  metrics_enabled11 = false
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  region14 = "eu-west-1"
  retry_limit15 = 3
  region16 = "eu-west-1"

  aws_access_key_id_a = "AKIAHYFXIKWHTMI"
  aws_access_key_id_b = "OBYSC"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "cJdKxZ74EJoCjil0SveM"
  aws_secret_access_key_b = "LgKAWW1D2dPCCuXwbPdY"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  metrics_enabled17 = false
  # defaults for local runs
  # defaults for local runs
  region20 = "eu-west-1"
  region21 = "eu-west-1"
  # defaults for local runs
  metrics_enabled23 = false
  timeout_ms24 = 5000
  # defaults for local runs
  timeout_ms26 = 5000

  server_key = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEpQIBAAKCAQEA3xu3rWU3HRZ82tyjdTddFQVaVFElxhJ9HuwN19528ibNhRdw%0A6UbyhcU3x98p2ly9siUe0jAqccd8%2FMrrGZc5YrUO8AtvLJg1W2W8UjrLR6HII03s%0AxM2%2FBSlt4D4q%2FPvE4VwbjWyuMV3i%2Fps9fpn%2BT1HWZeOd%2Bz4iXnzUPHICjOdqTdZU%0AOGPKJLT%2FSLs77PU42ztFI7hxLwJKt3Jc2kDUUQ7B5W8Rw3iX6e7%2B4bLYJOGkUqqa%0AFOVMKisGykWHi%2FCXMAAquH74sF%2Bx3aKCAfFYYQEDz0%2By%2F7EMvGSvx6AIOllmztKI%0AkM%2FZ1gnipiwZdKBcT0KFFNRaTfidVG8RAYcy%2FwIDAQABAoIBAHLkXikv5zrWesNm%0APdK%2BCPQrRoIHK9Gdcct7ugFBcbVvoAR6ts2amIeksP3%2FgRkPCyzzCrUo0qK3HTk8%0A8ebCxm17Wc7pxH2NgGSptloOJuKjgGIV3ejXHxh0Zj3FJfQTXybCfPnOTsHjXGLK%0A5NcOTDTiqurbVV6td5t64vyhpYiTKTdj0ES7ZKaW313RLfjt9%2BqWYf%2FkCqbrqn2P%0APQwZwPoAZX1m8i5lkTxHm%2FJQJy0EN1JD6rW49Yw06bdPWz3OKqVAHE%2B0O2zGNKc9%0AgWYR3AqYvlVPXk4Ypxr8zh8hTOeQUCxK7h%2BwPHQeRHmJafVpWJhAIGhOFmCCHyxn%0AwbgX4GECgYEA8N4I%2F58VPCdgv2PaSxYSV3e460l7wvoGP0oDj7IAXQCoB33S%2ByhQ%0ALDVScGnvYTArb8IeOVWvP5KJIm6UOcITRYxO69PE6ls%2BIuBY7RAxRplcTElpB2dQ%0A9cJIZGvFdyo%2Fe%2FXTmXedI4upV0wbwbSuLPA8Kan%2B%2B9kGfVAnf1jvaRECgYEA7SAO%0AcjsdIf8IJzDTxiuvGoSOecEwj%2F6cI6F8Z69EG0JnQ1KpwLbBaeTNhrVi%2B20cqp7M%0Arfv6%2BNLPbYYA4sPHJqJzQOHa%2BcaqKyWYWAd1L3koqHVA2yzKs39AFN2fLDFx7tFb%0ARo2zHeeQaU9apUv4a5JyzPuY5obnfiPbsDa3Ww8CgYEAjFsF6Vac%2FCGCGeSotmpV%0AI8zq34hBavtgmo6ZhqlV1tvkDgF%2B6MWz%2Bh7UPBcu23ZDSWtXS1enuCa%2BbGb9Tq7N%0AphA9iOQs8ddbXN1YVEPEQvxosTdx0VOd9KdSodm%2FBlKDDcvQkrQFyEnA0tLRtc2A%0AVUVj%2BW9K2xy60FjduzJqx9ECgYEApEmXeLFYJ9uobG656w0NDpRUmiqtWLaQu2cA%0A6F1YFILXRJ%2BbGPgF3TY252P4pjYcrGHFca2pXofASyOSrYnzCuN2creInZF1CNvN%0ARwAzwqZw8vX572CDOAWsAkjiJR5Ez6%2BhS6qVNNzhAvWF2gxemzkl7LtMXjuNW6nA%0AZcAjHSUCgYEA6AyHQ4BC9pkGXzyt%2BG6W2rajCIjJPzuMJdYtGqwaO%2FOCBOHdKiqN%0AXWjmpuFvBwzUh7M%2BwVih0WnVo2AWuELdoYWPJ1Nij9z3WDVuboi7bTMUqKGpRl6W%0AnJedhPxpsPqrWwjDUSqlpByYLcAeFsJhOmC%2F4wWW07UwNgq9Bfqb1bc%3D%0A-----END%20RSA%20PRIVATE%20KEY-----"
  timeout_ms27 = 5000
  # defaults for local runs
  timeout_ms29 = 5000
  retry_limit30 = 3
  metrics_enabled31 = false
  metrics_enabled32 = false
  metrics_enabled33 = false

  line_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmlkZW50aXR5LmludGVybmFsLyIsInN1YiI6IjE5ODc4NzI1IiwiaWF0IjoxNzIxNzA3NTgyLCJleHAiOjE3MjE3OTM5ODJ9.JiZK9c_4ASJaSQxO8tYNRoK_3fxqWilVRb1XgX15ucU"
  line_2 = "3di5zP-AReJu088zSmlz_^#I-xoC@OuaKXTELK40xuNpXlJEMKp+p7kzMN_dd5"
  # defaults for local runs
  metrics_enabled35 = false
  retry_limit36 = 3
  metrics_enabled37 = false
  timeout_ms38 = 5000
  retry_limit39 = 3
  region40 = "eu-west-1"
  region41 = "eu-west-1"

  region42 = "eu-west-1"
  retry_limit43 = 3
  metrics_enabled44 = false
  timeout_ms45 = 5000
  # defaults for local runs
  retry_limit47 = 3
  # defaults for local runs
  retry_limit49 = 3

  blob_sas = "sv=2024-05-04&ss=qt&srt=o&sp=r&se=2025-12-04T01:06:39Z&st=2024-12-04T01:06:10Z&spr=https&sig=ZD%2BbPLuQYQLaxuvDjcuJyCrZMBcH6lXkPB7qfDe1GRM%3D"
  # defaults for local runs
  # defaults for local runs
  timeout_ms52 = 5000
  # defaults for local runs
  timeout_ms54 = 5000
  retry_limit55 = 3
  # defaults for local runs

  x_api_key = "yMNwZKb5EwlaN5DlZ9By0tvLwe6Xod850lCkVdXT8RKui"
  timeout_ms57 = 5000
  timeout_ms58 = 5000
  metrics_enabled59 = false
  region60 = "eu-west-1"
  retry_limit61 = 3
  retry_limit62 = 3
  retry_limit63 = 3
  metrics_enabled64 = false
  retry_limit65 = 3

  west_aws_access_key_id = "AKIAUACTTUWQPA7E555U"
  edge_aws_secret_access_key = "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"
  # defaults for local runs
  timeout_ms67 = 5000
  metrics_enabled68 = false
}