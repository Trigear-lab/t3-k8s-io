terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  # defaults for local runs
  metrics_enabled5 = false
  timeout_ms6 = 5000
  metrics_enabled7 = false

  meta_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6Ikp"
  meta_1_b = "XVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLnBsYXRmb3JtLmludGVybmFsLyIsInN1YiI6InVzcl92djlvVVFiaExwVmt1aG1TIiwiaWF0IjoxNzYyMzU0NTIwLCJleHAiOjE3NjI5NTkzMjAsImp0aSI6IjNkNTgzZjA0LTJhYjktNGVlYy05YzhlLTg4OWVhMmZkMzQ5NyJ9.oW8ktO5fsnViW4QAnA8G6AVas0Mc_trp-IbJReBIghg"
  meta_1 = "${local.meta_1_a}${local.meta_1_b}"
  meta_2_a = "3OvxNtxKHoKQ"
  meta_2_b = "BrTHUcdXe2pePD22Tafk"
  meta_2 = "${local.meta_2_a}${local.meta_2_b}"
  retry_limit8 = 3
  metrics_enabled9 = false
  metrics_enabled10 = false
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  # defaults for local runs
  metrics_enabled15 = false

  huggingface_token = "${var.DEV_HUGGINGFACE_TOKEN_2}"
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  retry_limit18 = 3
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  # defaults for local runs
  region22 = "eu-west-1"
  metrics_enabled23 = false
  metrics_enabled24 = false

  retry_limit25 = 3
  retry_limit26 = 3
  retry_limit27 = 3
  metrics_enabled28 = false
  timeout_ms29 = 5000
  retry_limit30 = 3
  timeout_ms31 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucGxhdGZvcm0uaW50ZXJuYWwiLCJzdWIiOiJ1c3JfNURoT1JRQlp2bWFkNkpFUSIsImF1ZCI6ImFwaSIsImlhdCI6MTY3NDc0MzAzNywiZXhwIjoxNjc0NzQzMzM3LCJqdGkiOiI4NTY1ZTJkYS1lZjgzLTQzYWUtYjk1Ny1hZDA3M2I5YzRjYzcifQ.BPu9rpMkHPXhI09Lm4s-rvJBocGbuw45J6y9LnCZbEc"
  jwt_signing_secret = "b0zikP3JzSQpC6IQMj4GRtLmpVNmgqjmaO5wMU7mdPKW"
  metrics_enabled32 = false
  retry_limit33 = 3
  region34 = "eu-west-1"
  metrics_enabled35 = false
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  metrics_enabled38 = false

  attr = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEowIBAAKCAQEAuq%2FB8vypkbtaDbOMtRcYDp7HUM4Bc%2BcqTz2JOBllj5o0ht%2FT%0A4CFt532kqn86Zkf51cozPqqxiKnBcEGqysgVF4hXc2YwOaFICTB7ymUrSOInirsW%0Ad9nxeK8XjKP2GICgDx1ixTsxlQ1zMh54y2K8wZnigxaqkEdxyjOG9HHlJANW1uFJ%0A6hdzqJZ%2BLC4VNaDdKs9a8whQXngsLgn5Mzphm2K9eTGXRX4f35ONyR9H1ab%2F4roc%0AkzMeoy6XMj28xP0FlfYfDCOONd5JRSV%2Bfdvc8VtD5EUi4zI7kc2bzLTqfy5MPMHT%0AqYJTF%2Bn9ZLbAQeBLEpAD%2FuEH%2BGhb7OpNeyI%2F1QIDAQABAoIBAQCoMZNWvUZ08su2%0Ajm6V9OGKwoimh4ONjdZzn%2BhR76et0mvCnEQCqXugVXWW2pud7PjtIYg7zIO4seCC%0Ap9cdbVh7ZC4N3SJTubfx94mAFtgBiSfA%2BL%2FMaUIBzhY0csBU4QXTuFD1i1gnhv%2Bj%0ARwrjiuiusFsAadpvtL6TQwsyjq64WvLF%2BNqjXKABR8N0SDsvibCj3JMfdXeDiuJs%0AJCKVNKvvmAsuyd0CvfQTxkK8bDFBXQxhE4Uf9M7HG5r9hKomLnraUg%2BtXXWwFFo1%0AlKCWaQWsL7gWtgxwHZhgSYq2yNyfSswkkr8RpxvqXUbklnBJqR%2FC6xf5Z7vDzF7V%0AWj7%2FCVfhAoGBAOu%2FJgNE%2BzIlM4WvkjswBdeDoqGAL3LWjIYrTOgx9n7M0TYXfbld%0AByqRcbUIC5QB6xzR4BnKjfeWouNG0nGEEpyjKzzFXLpvk4dGI9vtfAJ3zyKt5wHV%0A%2Fd6VdpzEeTEoICx26SMgo33Xp4Z7Zk7R2R8nzB1iD3oHzdzpUZlMQnmtAoGBAMq5%0AnUMCvzBkXagA3rXH7lyW8OV%2Fuu6VRukIDlXluU73xlsN7sxXdCztxBk2zcufiizb%0AxlJat%2FvInfShCI4BncxkcIu2fTYpZ8itfNqtFkN9AWvtXgh3s5z5%2BRBUgQcrSxp%2F%0AwaJOvKcEhHuTwKfBKOSCHrdj%2B8QPTuRozKyQaHPJAoGALAWfxZCGD9Eek%2BI7Pk4z%0AaREtt1bGhX1G9G71h4585yS8FIvCcHDMu8g5IYMFFnhdPR576JUIealpdWNuPMBa%0A8WEO2%2BRG8pGPTP1uCM2KELPqvCEZOCCLrZrfcVrG%2FsTtbSAvXN3lacRxhg1ZB3Ls%0ARoMZ%2FIqpNTJr4Mq48BVrfGkCgYAmuymxiM%2FQRgyisW%2FbWRRQOkJSBoJHXNvMX86l%0AWJt729jYwqOyBK9cehyyGIde9N8oTODqEQz%2FnMeY2j9RKjvktffOqZHojCaY75Rg%0ADxumzzY7UYFaqsv1HMkZ9pskLIBP0sLC6LogSrupBISVSFEwvy9xKDgMsEQJXYBl%0AI73hCQKBgFxAC1fbbKEh3wjplXAU5CCzfhxxMdgPfscVCFlmZRYUUrhsnxXypJnQ%0Arri%2BuuiwXPpVXWsZI%2BeDTf5Y%2FdFudnCBPz3viYS2eBOMnBWVmMmMSQCZJUX0Eq%2FQ%0Ajt8XgnKx0D8v2B3ZqqSqX1EN0OJNhvGxeGa6vdxPZZGV28q8heEs%0A-----END%20RSA%20PRIVATE%20KEY-----"
  # defaults for local runs
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  metrics_enabled42 = false
  metrics_enabled43 = false
  region44 = "eu-west-1"
  metrics_enabled45 = false
  # defaults for local runs
  region47 = "eu-west-1"
  retry_limit48 = 3

  node = "mongodb%2Bsrv%3A%2F%2Fapi_user%3AIp%25239%2524m6d%253D%2525S_XbpXYwx%2523L%2528%2523IiQ%40events.8ejqp.mongodb.net%2Forders%3FretryWrites%3Dtrue%26w%3Dmajority%26appName%3Dtelemetry-api"
  retry_limit49 = 3
  region50 = "eu-west-1"
  region51 = "eu-west-1"
  # defaults for local runs
  region53 = "eu-west-1"
  # defaults for local runs
  region55 = "eu-west-1"

  mssql_connection = "<DEV_SQL_CONNECTION_STRING>"
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  metrics_enabled59 = false
  retry_limit60 = 3
  # defaults for local runs
  retry_limit62 = 3
  retry_limit63 = 3
  metrics_enabled64 = false
  # defaults for local runs

  mail_pass = "T8a2WU%2AYDIbcy%26-%21%40"
  timeout_ms66 = 5000
  region67 = "eu-west-1"
  timeout_ms68 = 5000
}