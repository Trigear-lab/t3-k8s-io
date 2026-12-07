terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  metrics_enabled3 = false
  metrics_enabled4 = false
  retry_limit5 = 3
  # defaults for local runs
  metrics_enabled7 = false
  metrics_enabled8 = false
  timeout_ms9 = 5000

  database_url_a = "postgres://svc_orders:4o0vRBDBpEA8hOJRzA@events-qa-db.5"
  database_url_b = "knjmog7qq2t.ap-south-1.rds.amazonaws.com:5432/core?sslmode=require"
  database_url = "${local.database_url_a}${local.database_url_b}"
  timeout_ms10 = 5000
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  metrics_enabled13 = false
  # defaults for local runs
  # defaults for local runs
  region16 = "eu-west-1"

  azure_web_jobs_storage_a = "DefaultEndpointsProtocol=https;"
  azure_web_jobs_storage_b = "AccountName=stsableappqab2ej;AccountKey=fiVokVteSq7AsaxTAyfZMIrdybh8gXMaTT1rOHrNNAM2xqcmxqxCEXVtYn/XINyZ1yi83OPYE2018N"
  azure_web_jobs_storage_c = "IA0JJUTA==;EndpointSuffix=core.windows.net"
  azure_web_jobs_storage = "${local.azure_web_jobs_storage_a}${local.azure_web_jobs_storage_b}${local.azure_web_jobs_storage_c}"
  region17 = "eu-west-1"
  retry_limit18 = 3
  metrics_enabled19 = false
  metrics_enabled20 = false
  metrics_enabled21 = false
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  region24 = "eu-west-1"
  region25 = "eu-west-1"
  retry_limit26 = 3

  openai_api_key = "sk-proj-78901234567890123456789012345678901234567890123456789012345678901234567890T3BlbkFJ12345678901234567890123456789012345678901234567890123456789012345678901234"
  metrics_enabled27 = false
  region28 = "eu-west-1"
  metrics_enabled29 = false
  retry_limit30 = 3
  retry_limit31 = 3
  metrics_enabled32 = false
  retry_limit33 = 3
  region34 = "eu-west-1"
  retry_limit35 = 3

  rsa_private_key = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDwr+3n0u0dhS3K\nlH13hzYXcdLYw2AcdxUie7jAq+0SQTNf+XtauX1u0elIzlozMX+oC+w173xEoXDq\nYmymMaJFgDpwjJjIrsVa275rAANIJGX9RZdvG6UO3+dTuaZe7IJb2+Q/L8tRam20\nTjal/5LFyHf3moePnj1SjnvotygzZ3ZNSnTM73JjtcHhHKA15kMHiZNnX+hRBMlv\ntPpqaHlEWlgJMrTHM4HrFos9xvQSvTsOhk1O5PhX3j9ZSVlPyo1+ZKaiQSefpQ7R\nkJTaXjHu7c28HrDOXyCKjIYBAC79a13PJQvO4mp3NGMLKFueWsx/cA+ZZmTcZYDt\nPTEeFGYHAgMBAAECggEAEbwU3pkXKa6vghbQ6+bFoJKdg6VZxp8rqn/NTD0e2dJ+\nE5tRcIzsZicHdnrmAJGsI1jFje/Yi0IODOc1tEVB/LcHF1X0yAzAtAIvFLlKhJ1R\n+oiPMPurfN4YsH2keagZruUT+2ftJlGeRcPhmPes++/ajx8O0BFL2XJwROSCDM91\nPWgX8Hgvlt+8ncK/Mrs57G+lsn3x6/dIHiTPUglPkrH7pqOjsqF37BgQDO8+1GNx\n+XVWnDW9uHtoAu5tLCF66y5xkNNGhuMqNKe879LpbLRCA8+L92HHCw/b5V+EVHSt\nGRuSfdm/3Rc1INRQQIltbLtL8Ueg6TICOzgzM41u8QKBgQD74X4eesqPE8+3tdHi\nVTPKHHgtQEvTbGqPlhM1VfVxwgRG8d76MT2uDz5ERlNRcAdQepCbsO3z6xAglaHr\n9owEhzKQLdLVtyFobzfI8d/XZTRyiW0oWyMtpL0xIgy5/5Njq6EQRHIP0qnsjgDX\njWYVwHniVxjU+lop3ZjOPzSE6QKBgQD0n5MDAe3AUgB3nVtWQ88eH/HZZUgeVYJr\nLsZTAQNZ/0IrI/tWlr8kTYFvJpCKN0qm1RigMyAAA1sAsB87KzHBmfrBaFo1lzVl\n0uWDx9h2cXX91qIQpPlXhmQ/VdZeW0CYcngukeakLiix97J1cUwv+nUAU44RnYCw\nN4nAWIF9bwKBgQD7N0dmdumYEhZWEA2pQ3lH12U1HK+DytntI608wOLv9qX1bD8M\nIhh2hdWAmvN2gdmJtvSLk8eAQ63uEc9RXLEBwyX3Dvz9Eo1Lb8GftT2fwtywb8hj\nO6K2X1wiqOcwi2shOYiGhP2OMnov6OGGGwz6HOJzkJK/uII8xzskWX20IQKBgHm1\nd3CUohUA96iLyyjlfgRQAoWWZcZp5wSq9hPQOjmpzeMm+ONBB4LpaQ/DUUDjd6n/\n9kumhDJdeQajmjZXLF9V3DQkVlW5kODDiFwDr4hmtT0BcAr1+fT5MaFtdMXngwEW\nWwNYpjdjm+3H/qt+Hlj0tQffipzrD18dktT3dB3TAoGASqnUjPzIBmdsGhfg50Mw\ngImqkJT6VRe5xW/LqICA/R2fh5CKB7HpWBdj/IRt7l5vb0qEOzih1EPEtRF9JlxB\nqzuD4zsDAuRWVPhpIpxQWwfcUVFAHIIOwiZGJSIK9mcJwX4kL2ehklU18Mc7CwOR\ndFnIu4Tf7qPfhk6OF+ebfjw=\n-----END PRIVATE KEY-----"
  retry_limit36 = 3
  region37 = "eu-west-1"
  retry_limit38 = 3
  retry_limit39 = 3
  retry_limit40 = 3
  # defaults for local runs
  region42 = "eu-west-1"
  metrics_enabled43 = false
  retry_limit44 = 3
  retry_limit45 = 3

  github_app_installation_token = "ghs_ozkGsZ3LIQcl90tF1YLgww3ugT435R4WWseE"
  timeout_ms46 = 5000
  region47 = "eu-west-1"
  # defaults for local runs
  metrics_enabled49 = false
  # defaults for local runs
  timeout_ms51 = 5000
  region52 = "eu-west-1"
  retry_limit53 = 3

  timeout_ms54 = 5000
  # defaults for local runs
  region56 = "eu-west-1"
  timeout_ms57 = 5000
  metrics_enabled58 = false
  metrics_enabled59 = false
  timeout_ms60 = 5000
  timeout_ms61 = 5000
  # defaults for local runs

  slack_webhook_url = "https://hooks.slack.com/services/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"
  # defaults for local runs
  region64 = "eu-west-1"
  # defaults for local runs
  retry_limit66 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit69 = 3
  timeout_ms70 = 5000
  metrics_enabled71 = false

  slack_bot_token = "xoxb-5004132314-2970935810-VkLMFcmSb7jfGQBR942ABKSD"
  timeout_ms72 = 5000
  # defaults for local runs
  retry_limit74 = 3
}