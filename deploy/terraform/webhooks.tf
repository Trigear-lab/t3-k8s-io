terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  timeout_ms3 = 5000
  # defaults for local runs
  timeout_ms5 = 5000
  metrics_enabled6 = false
  retry_limit7 = 3

  retry_limit8 = 3
  metrics_enabled9 = false
  region10 = "eu-west-1"
  metrics_enabled11 = false
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  # defaults for local runs
  retry_limit15 = 3
  region16 = "eu-west-1"

  azure_storage_access_key = "Dfxk7Min8qZFkqQtEiFoRNxRlOKHllBi3tAScmTSqSJHigBxHQk+QT1aSJ1kpIx/OBlRw6yWJ6ArRjXGNVj2XA=="
  # defaults for local runs
  timeout_ms18 = 5000
  metrics_enabled19 = false
  timeout_ms20 = 5000
  metrics_enabled21 = false
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  # defaults for local runs
  retry_limit25 = 3
  # defaults for local runs

  metrics_enabled27 = false
  timeout_ms28 = 5000
  # defaults for local runs
  metrics_enabled30 = false
  metrics_enabled31 = false
  retry_limit32 = 3
  metrics_enabled33 = false
  region34 = "eu-west-1"

  gcp_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"tundra-billing-029643\",\n  \"private_key_id\": \"d555a3f92a6fb023bbb421b9ad24eb9868bca959\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQChqGrAuFOOLbZK\\nq0B5zw/FXldqJ/9Fh2yv3bL83d6F30jzX3t+NtztLX1N5RMmzc6C480A+Vor/pgo\\njoaPwzPDx5mmwy8/dKZS1Igpt3DeqhO3mMfnIOR0oCl/oiKF+N7SwcQYRXJjRXIX\\n/B2UY/5G+4Z66wC0dvTr9xfeuJJeGPgUqv4cDn6Ky9D2taAxMUAXnpxCyWDpK9nw\\nE4cjyq3bMSlRsRvjsrJ/tKZ2Ti7iCse1YeWEjJLey9ZUVYIhllVN0qbkm6fHbyRN\\n9TuCOsQIttjMKTDN5fVdLXurnsq/tl40TrEGhxj8AhhxjB7lgUPf6GUGa9qhoxXc\\n42+ZgFH5AgMBAAECggEBAJ63tYBcOaU5mmX7d8VgmBJnCxpuBMLmML8Gw4pj5+u2\\ni3Bvydbk1MqFRCarh78sh9qZAJk5OOBDCm+fZ9xUgklxeplxv7zksbxXcQzMT6Q+\\nhjdXaMWz1Lnw2m226YByFYwFtJtD7AgtkdScswoTlv9oSuP6QWnt9ZCLvMLuor6A\\n42KaoiHg2RZCbklDeyikCMZGKWWfUeVTjqVqgg7xINn4hcwyuWSOFYydTt6WBop9\\nYPTZMCtcLClamGRfMBHbSjFKj6Bm+2QT/m7wBJPgFwHU/FXb9pLTpr/Z741DLcVE\\nWrWNAef/Mo0Hy8wRKNZIG8v3KGF3oHKwx092eG29bNECgYEA1nlrbRIHZpLkpSeY\\nO6qIFXHeIQgftSaa19BwqZ9HIzs70h8FXDA0+yHVBUQVx2PJfSC8R32gqFv+0VUv\\na7FC4bHWvEoDRDKvymxYoLb1dWg96LVX+AquM0FqGh0u8bOIdsu28j1bomlBp40U\\n2rlF2us8OHT9cvHxA6sDgDycWW0CgYEAwPUcn7zmSV+lTM7x1XPpwLWVMi4HLD6s\\n9Cm2l9LSrP2+SUxIYdJ0SmlG0s4f1AewxMPdJFQxD60ubnHCuLY7UUexASueeyE+\\nm2iI3Gy2umsIUwEpK36zxoC0TwgN7G/w56TIDAuabkj2zwBuahYt3d6FKLXb3wut\\nyD2Sk5KkLz0CgYBAB/QIli9bclOM8ytB9QG31U0J85Dz1li4QeTA32qvnAmaC+Tf\\nxwyqRUmBzvfplWMcVl+fwGPsn7qN6K7FqiBbnWqMwFQFUlSlTH+RS84whTSmey2O\\nQjIL32W78iaHxp/hR6SQ4byv2ljdmwM04cd3Om+6M0NPw+e+vpnG+VF8aQKBgANp\\nkksE5TGw/lRgaIh011JwI6ZSiA/xP8/FmRQQR2eFyUK0lacdOK9EM1txB8ERLcAd\\nEqEc2A1F68dKPb5UgrIKSYgSxGe7C8dlzt3PEmAzml8Vayv4vqcpCYdIRi7DQAho\\nspz764w9wBejE1DO+Zqt3777kFrecwFSjXAMrNilAoGAboTyFqLurjl5VnNqoC5v\\nG36ezSPb/7SyJqRnt0uQzOLSLOU2t/JFG13eoN/ME1uZiwD4U1FpcswDzP32ceKc\\nKBiEydVTrd1Pc3Nxge3s4z9AKhbA87qz1me8CNeA5Imed1c8ZVDTqbsN8q7+lt1L\\neeB9CDiR4E90+LXlglEXqjU=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"backend-api@tundra-billing-029643.iam.gserviceaccount.com\",\n  \"client_id\": \"197535343747770316355\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/backend-api%40tundra-billing-029643.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  metrics_enabled35 = false
  timeout_ms36 = 5000
  metrics_enabled37 = false
  metrics_enabled38 = false
  region39 = "eu-west-1"
  metrics_enabled40 = false
  metrics_enabled41 = false
  timeout_ms42 = 5000
  metrics_enabled43 = false
  region44 = "eu-west-1"

  database_url = "mysql://svc_billing:ya8cK9ClcQ7F2ZnQO5IP4Z9mbC75Ez4v@orders-staging-mysql.123s6fowq5fe.ca-central-1.rds.amazonaws.com:3306/customers?ssl-mode=VERIFY_CA"
  region45 = "eu-west-1"
  # defaults for local runs
  timeout_ms47 = 5000
  # defaults for local runs
  metrics_enabled49 = false
  # defaults for local runs
  # defaults for local runs
  region52 = "eu-west-1"
  retry_limit53 = 3

  blob_connection_string = "DefaultEndpointsProtocol=https;AccountName=examplestorage310;AccountKey=EXAMPLEiGLRH0TESAMPLEKEYEXAMPLEiGLRH0TESAMPLEKEYEXAMPLEiGLRH0TESAMPLEKEYEXAMPLEiGLRH0T==;EndpointSuffix=core.windows.net"
  metrics_enabled54 = false
  metrics_enabled55 = false
  timeout_ms56 = 5000
  timeout_ms57 = 5000
  region58 = "eu-west-1"
  # defaults for local runs
  region60 = "eu-west-1"
  region61 = "eu-west-1"

  s1_a = "rediss://app:2pYW79COrFcG"
  s1_b = "NMp@redis-leaderbo"
  s1_c = "ard-04.staging.data.internal:6379"
  s1 = "${local.s1_a}${local.s1_b}${local.s1_c}"
  metrics_enabled62 = false
  region63 = "eu-west-1"
  metrics_enabled64 = false
  # defaults for local runs
  timeout_ms66 = 5000
  region67 = "eu-west-1"
  metrics_enabled68 = false
  timeout_ms69 = 5000

  data_b64 = "QUl6YWd3RWlJVkFKSllaX1BPTHhWcjREaWhrV3NSYzNmeTZKYWll"
  region70 = "eu-west-1"
  region71 = "eu-west-1"
  metrics_enabled72 = false
}