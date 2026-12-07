terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  # defaults for local runs
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  # defaults for local runs
  timeout_ms7 = 5000

  storage_account_key = "N1JH3FMDHXARiyoZVB%2B1KZ9hAkrMG82jBGt0fRYIqqLoV6jRfejeb7VWmgg4wlk%2BGCGcnV0Yinu7yJlWOErLVA%3D%3D"
  # defaults for local runs
  region9 = "eu-west-1"
  # defaults for local runs
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  retry_limit13 = 3
  metrics_enabled14 = false
  # defaults for local runs
  metrics_enabled16 = false

  metrics_enabled17 = false
  # defaults for local runs
  retry_limit19 = 3
  timeout_ms20 = 5000
  metrics_enabled21 = false
  timeout_ms22 = 5000
  metrics_enabled23 = false
  # defaults for local runs

  aws_access_key_id_a = "AKIABBR"
  aws_access_key_id_b = "JRBGI3DDU25CN"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "zSb1+gU4ve2keQfvz0fdS"
  aws_secret_access_key_b = "1jHboc4Xlltf"
  aws_secret_access_key_c = "TRniLmK"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  # defaults for local runs
  retry_limit26 = 3
  region27 = "eu-west-1"
  metrics_enabled28 = false
  retry_limit29 = 3
  region30 = "eu-west-1"
  region31 = "eu-west-1"
  retry_limit32 = 3
  region33 = "eu-west-1"

  postgres_url = "postgresql://etl_loader:Qo%2C1%21%3Akp_RrtN4J8~b%7D%2Cab%3A3%2A76%3B1W@payments-uat-db.jskdcmoqinm4.us-east-2.rds.amazonaws.com:5432/notifications?sslmode=require"
  timeout_ms34 = 5000
  # defaults for local runs
  timeout_ms36 = 5000
  metrics_enabled37 = false
  timeout_ms38 = 5000
  metrics_enabled39 = false
  retry_limit40 = 3

  blob_connection_string = "DefaultEndpointsProtocol%3Dhttps%3BAccountName%3Dstwillowetlu4bu3%3BAccountKey%3DebQ443LOVc%2F%2FSDCiiZFKyNc9I660lKlRk4PDtNPLdboIPqGXyNI1c%2FXEvc%2BIUKv%2B0aWhJNOC%2BQArcmX7XiwXFw%3D%3D%3BEndpointSuffix%3Dcore.windows.net"
  # defaults for local runs
  region42 = "eu-west-1"
  metrics_enabled43 = false
  region44 = "eu-west-1"
  region45 = "eu-west-1"
  retry_limit46 = 3
  metrics_enabled47 = false
  metrics_enabled48 = false
  timeout_ms49 = 5000
  metrics_enabled50 = false

  east_aws_access_key_id_b64 = "QUtJQUY1SkM2T1NHQVIySDQ0WEI="
  eu_aws_secret_access_key_b64 = "cFVHTVJFRXNSaUlMOHZaMy9EWWd6cE5uc3ZmYnNqN1N2Umk3dEZkdA=="
  region51 = "eu-west-1"
  metrics_enabled52 = false
  metrics_enabled53 = false
  # defaults for local runs
  retry_limit55 = 3
  metrics_enabled56 = false
  metrics_enabled57 = false
  retry_limit58 = 3
  # defaults for local runs

  val_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFcFFJQkFBS0NBUUVBM1JWbzZPMFNBTUdraVdRUUZFS0lTMGkxVkxpRy9uckFFL3dOQUZqOW04VDBQYm96CkNVYTJCRFM2MytwNjczL0x1c3dpUFM1cksrUnl4ZVJHdzVtOHdVRXNvbi9Ec2lVK0F1MVdkcTlmU09kVWNiSDAKMzBOZE41TXhNNGpnRU5rbW1rYktrTlFrRHowTW1obzBQSWxncXR2K1ZkL3RrMGIweW03amJ2anBkMGY2YVdaVApQcHQ2aGFzZjlIL2RVd2wxMkwyemduUmxVSS9rbE5JYzZjY20yMGZRaEhqNFFLeGZDTmVQS2pVckJhVkp5Z2NGCnI2WmlEVnNyeWovclA4ZjJ1UDgyQkFZS2ZLdy8yZVY0MGU2b1FGSDRUbEdFcWgrK2ZKbUdJaW02OE5nRFNsb1EKejVYck1WazZ6eHBFNGw4QkpiQnVvOUZ2UTJFMW12UC82aVdtNVFJREFRQUJBb0lCQUJNYWlZRXZFeElycVdzUgowVzNldmVZN2R5ZkY5aXhCTVIzSTl0cWoxZTVDMjVRRjVla1VTaUFjNmxUMDd3Q0krM0s5dHV1d2VpUkZ6a0VaClU2QU5SY2t4TjRrbkh5TGlvdlFmekF2ZlpZMW9KOXpYTXNDa0VvYjkyZytJOFV1alovbUd5blF2VUpwY2ZSMUgKekdHNndUYWlZZHpMeDd5bE1mdllEeUVFc3kvU1NFYm5OK0xsMmZaYys4RGtzRmI2UFFOaWlDOU5Eb3JZeUEzSwpRNlVVcVArTkFxKytGZ0JXbWFMQXJWUE85bjRUODdZTUtnTkNrS0dYVWtvVTM2YzFsR0lGYVl1aWhVNXltckUyCkwyZXRQL2pFK01MUzBFenRENmhnY3gwbTdmZG5nOU1RendraXBwdEd6TEVvK3dKelNsZWNRcVRSc3pIMjVpZGYKQnZic2xlRUNnWUVBOWY0YUQ1TGE1N3BvaElMcnJybHZxUC9SeGE5NTVOdnFCWFF5NklMQ3ovS09Ec1MyZytneAp5eWtlR0RQTWwrcVpjWGw3dSttWlpTMVZ6Ri83b2lBS3VMT2FxTUtaSDBaTVZtMDh4L1JqdFNHOUlib3hPejVMCmU4dzVLL1VBWGVyVHJRUzBCVm16MjczLy9oNXZMVkdUbUtLYWtYTXp2dm4wWUM1UkZSZGx3WmtDZ1lFQTVoUGsKa21uOVlhVktNa3o4eHd4ODB1QnlRVERudEFvc2Y2d2N4RHMrZUhFemg4TGptaEsra1haS1kvL1g1eGlWeHZTbApnVGpOVEQvUVphS2hnd2RjNGRIRzhHTzd6akVXOFlaTHozblZwVHFvSGZlN3lmUHRYbFhIZlZHN0pYN3JwUEx3ClVDejYrdm5GcEUydXZ2ejFVc1hJSk5aZXE5T2RZUmtLOXpZNDl5MENnWUVBNmh2cGEzYmsxSEtvYzZ3eFpyamUKVnFVWVhCNFRVTVltWXdoaVJydmpjWW95dmtWaU9na3FFbUpRWE5JM1hVRU14VnpMY0Z2eCs4TjRpeWV4MEdyVQpLVkhzMTcxVGd0c2hYWU5hdkNXUEd0eEFKakFRR0lUQnk5RGhmRDhRR1ZHYUlHaUFkek1XcEFPZjlKVzhVeEgyCitPV1BXdXViako1UGY1VzAzdkRFaThrQ2dZRUF6Sk9KblFwelMzeXVRWldrK2RSSHRUWHZRYm9iZkVIRG1XNVAKVWNpZjNuWkJiSWpFMmYycXh5cVlNTnlQZkNPbklmWHNwNzc3Qkw2RkxhbnkxTkFhTFl6YXlHclYxaHhlR3puZgpkTWNQU2RDakphcGVwczZuRkVkUGowVzZFemdNaldtYWRwL1lOb3NheXVKcjY5Uit5aStrcStTVTMxSFZVVDMwCk95WlNkcTBDZ1lFQWdXWEsra3RUOVRiUVJlakVXVkMyRWRHN0JzbEt1UlptUE1KZTZsV0IvaURiRjNOQUpDcXAKbGgrLytWZTA5OUxZTUtGcVI3aHpsbXJKdzZCaU1HV1JCRmhBZk9Hak9CUC94WksrT051N2czMmNYMzZ2MmVjcQp4dm4yWDdCMm5vSE43cjE0ckg3Wm5RWlBYR2FKOHkvNzJvY1ppdVpMeXNjR1lkQkkvSzV4OVc4PQotLS0tLUVORCBSU0EgUFJJVkFURSBLRVktLS0tLQ=="
  timeout_ms60 = 5000
  retry_limit61 = 3
  metrics_enabled62 = false
  retry_limit63 = 3
  region64 = "eu-west-1"
  # defaults for local runs
  retry_limit66 = 3

  slack_user_token = "xoxp-7622771642-547074485784-7116298850-f4cfca2b6905ea11a1dc02b600be61e3"
  metrics_enabled67 = false
  # defaults for local runs
  metrics_enabled69 = false
}