terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  timeout_ms4 = 5000
  metrics_enabled5 = false
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  item = "xoxb-8326269983-990136286010-AB7gv4bhgBScPJHxZOcstYva"
  # defaults for local runs
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  retry_limit14 = 3
  retry_limit15 = 3
  metrics_enabled16 = false

  attr_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmNvcmUuaW50ZXJuYWwvIiwic3ViIjoiOTkxNjM2MjIiLCJpYXQiOjE3NTc4NDk4MTksImV4cCI6MTc1Nzg1MDExOSwic2NvcGUiOiJ3cml0ZSJ9.6R8ODIjRuZ3PBZwnULyMA2VId3jFFNeDt-hNosOMIbk"
  attr_2 = "kX^+1c.+@8GOq21sl4VBwIVXX#H&yFu8U=G6N5.&*ML"
  retry_limit17 = 3
  timeout_ms18 = 5000
  metrics_enabled19 = false
  metrics_enabled20 = false
  retry_limit21 = 3
  metrics_enabled22 = false
  retry_limit23 = 3

  default_value = "${var.SVC_SLACK_WEBHOOK_DEFAULT}"
  # defaults for local runs
  timeout_ms25 = 5000
  metrics_enabled26 = false
  # defaults for local runs
  region28 = "eu-west-1"
  metrics_enabled29 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms32 = 5000

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJod"
  jwt_token_b = "HRwczovL2F1dGguZ2F0ZXdheS5pbnRlcm5hbCIsInN1YiI6ImY2NDU4YTczLTkyYWEtNGE5Mi05OD"
  jwt_token_c = "ViLWRhN2YzZTE1YTAzNCIsImF1ZCI6Im1vYmlsZS1hcHAiLCJpYXQiOjE2ODIyNjk5NTcsImV4cCI6MTY4MjI3MzU1N30.5bknXJDIyfFYszy2YsYicMccooB4qUKx_l1vFXnUukM"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "m$Q-44$c6AF_HR1.zp8U^j_AotIMC6XA"
  jwt_signing_secret_b = "BEO%"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  # defaults for local runs
  metrics_enabled34 = false
  region35 = "eu-west-1"
  retry_limit36 = 3
  retry_limit37 = 3
  # defaults for local runs
  timeout_ms39 = 5000

  aws_access_key_id = "AKIAXA455WJTXEXAMPLE"
  aws_secret_access_key = "FSHZjWNcZDd8RVANT0i104ZRANNHJGEXAMPLEKEY"
  region40 = "eu-west-1"
  retry_limit41 = 3
  metrics_enabled42 = false
  # defaults for local runs
  timeout_ms44 = 5000
  metrics_enabled45 = false
  # defaults for local runs

  storage_connection_string_a = "DefaultEndpointsProtocol=https;AccountName=garnetmediauat2ay;AccountKey=yF731+SnWgNuZSES7L/dUWV7q"
  storage_connection_string_b = "6n9X6nvGjI2/9uuiTznHb9hTP9zdcTUtDVK1ZEeJoDcQytAByTCGShlgfGpBw==;EndpointSuffix=core.windows.net"
  storage_connection_string = "${local.storage_connection_string_a}${local.storage_connection_string_b}"
  region47 = "eu-west-1"
  retry_limit48 = 3
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  region51 = "eu-west-1"
  metrics_enabled52 = false
  metrics_enabled53 = false
  # defaults for local runs
  retry_limit55 = 3
  region56 = "eu-west-1"

  entry = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"orbit-payments-788187\",\n  \"private_key_id\": \"69cdfc4fbfbe7c418d3c1d5375a78a46bbe452b4\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQChtoxn0QVwQ7L3\\nuqk0XNVquWB74igOPADF+Mm3vytbZWtSyaWa5t1KoCVUzeecf+KlNKmod2xResyG\\nnHfsWDh8pnr7TRCQQKNrIUOYqWHREE9Y/MoOOZ8cTTFN2FlE/HrpcZEzu6xHlkdV\\nTxGH5l6P3unXqEzW2IN7vCtBvP1nmIcLUi+OiB6VpnptbVQcPrTaOQUxiw9JmtA0\\nCGuf34oC8SNXW+OdouY7nnFCu6tdXSs5S027BEZNEH0eovIHmIxB97jyuUEJyE3F\\nXt/h9lYI7366GdLcDRcsuU2qCL06/f4BCcseV4DF/v1Cwa0RAYl7k1Qnu0+4QQ6p\\n95DbpwSJAgMBAAECggEBAIs0+ejkpineHVHj/YR15cHZkpUSOikGviOt5vemOUyU\\nIa9CpqyR0C1NbtVx6s9tx00v6Fx9cWEytJ2sVA/AYd/r8DIkRP3opsSx/d6M8Qdn\\nYubXtZhJQg665JZ+h1o7fhM3ECfYhpWZaA6n4g964Cw5WFOtLXhFKep6MUKFzh4+\\ncKUrtJPxsLbBu9FQq7zG7MLPtamGOcEnEsm4FpN9jBRkUGnI8gy+iE8lKJFFOz4x\\nYqo56DbaDl5qo7OaqKogKPvcFT9c2V64uny9lQHWbd/pzx0dyM5uJUluWP327Bh2\\nN+GAJfTh9A0Y+nXLcdnTU0BEOoSvTdPMiDf5qcJ38AECgYEAzzf5WC4lqRbEb2Sx\\nInM7vZXk8L6SK6ITgRTt/6iiwjurEs1MuNWivCRwVyCvAnfRbaDmwnzO+CG23n8O\\nZBE33blzDTNzIKBhtLcNkcOew+dUjHCdI7SqVQT7lsvJKd6l2tIaR59CN4jNhomo\\nO0n6raJCGYRYNP4sAqjLxmmUgZkCgYEAx8guwnfhNB04W2RzBeRRC0Lkcyeg4QHX\\n9CVMOfZGXbIk74No7IjCpXRXhhC1CwqEL5pLxmlTDJHl4UgHI8tbOO8C7GKMuu6e\\nY2CKb6n6tlTmrSMYB2Jhgd3jBYO2TzBWB8bbu05B+CUsyGhWZY5fYDBVwQ87O9Hr\\n+KvtDbGqUHECgYEAwLI8nVPMkcEqSqxITND77QFHNNkC9LBzksXzzJr1P8pc+88O\\nWZPREUSRc3RhStpBVsEZ1iJaFUTE2YMtzsB0QywBYXVGykBam8LeS36uVV75sN/I\\nQTvwab+IdmJrXxQ9B4/6AECJQztkZIf+eaQCCRWqgjAgFqeGJbLyTEBCaYECgYEA\\nnbbZuynaPkLnD7cf2sHgfOxk3selCJxk+FdNcuCJskQFRpPODBT23JkY0zxzP/Eg\\nY1gCg/L33g97k7pB8K8EJ9D/1M8D3DquDTPUdcyRoMkrhfkTahjvcw9QvjS5gpBd\\nCiyhoJ9qEtR+IwPDWM7pWk0uFYfJsjLJf3lyXYIpOvECgYAtZa9DEyWEcDdH9ykK\\nyiolkp3fYocqIrWYOWzWg+jjFZGCon4fJc7wxwFgk8pOLe+3jnQSqKBrhtToiGg8\\no6Na8Qqz3pB24ncvy0Hk7X9+q/jN57LY98XeKdSjvRflQnKV0FMuFKJ9anLyEZ+Y\\n8K7nSMpmqoyp4hhTb02Bkl6nqg==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"storage-sync@orbit-payments-788187.iam.gserviceaccount.com\",\n  \"client_id\": \"108285353129664038900\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/storage-sync%40orbit-payments-788187.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  retry_limit57 = 3
  retry_limit58 = 3
  retry_limit59 = 3
  region60 = "eu-west-1"
  retry_limit61 = 3
  retry_limit62 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  entra_client_secret_a = ".IX5Q~gkQjRSNq_Msea4qgsf3m"
  entra_client_secret_b = "4qpq4P23oiKuIx"
  entra_client_secret = "${local.entra_client_secret_a}${local.entra_client_secret_b}"
  region66 = "eu-west-1"
  metrics_enabled67 = false
  metrics_enabled68 = false
}