terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  region2 = "eu-west-1"
  retry_limit3 = 3
  retry_limit4 = 3
  timeout_ms5 = 5000
  retry_limit6 = 3
  timeout_ms7 = 5000
  region8 = "eu-west-1"

  anthropic_api_key = "sk-ant-api03-55QalPICyHI7YiOE1_vJ-DksMtddCLda_6J5kxkevaIqTcUHeWgyYd3NarzVI3kRr_6cgVZH0R05e2YcbdYs7ggkmR1cbAA"
  region9 = "eu-west-1"
  retry_limit10 = 3
  # defaults for local runs
  retry_limit12 = 3
  timeout_ms13 = 5000
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  retry_limit16 = 3
  metrics_enabled17 = false

  gcp_service_account_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"drift-infra-009214\",\n  \"private_key_id\": \"8082c08051ac5283a515c796e76a6140583c6592\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCrqnCJDcohWi3s\\nyenj6uEWv2e9UMSPyp/q1HMvHUDZO08rMWcBHO6DUIaWHVg7rqvlo+569xIIb1mS\\nv0rv98eBJAj9RAm9bYDtPcQXXlauBdwhVP/orWYuOoXAZ28tAsyEuOlZ46UY+Xtz\\nvCYP8XhM/mlTtEHCtVMWR7j3MX9AbVAQiSRrB62PRy2HBASHcvchetIrOHnITrrH\\nNve+U2vIbT+GtPEMXwDzQ+aU7fmc6ka0ivlvnIb92Zn9c5wuJKqg+77YmQjI8YQQ\\neQGI/u2IYQuMk5N05zFY+NxG/dZwtDLDVfYE48fFLKhK12+I26jFkq2Wn0o3rgX4\\nizpvnm+VAgMBAAECggEASMzaNrU7YFOPIFkssHR+ipgXlYi4I0bJ9NuuEW/1fWqS\\nk3268hTj7ZprySOetIjJ63RPAaTf5+XY9cvcKtJIsDKpAUcmXkgfIf1MuKBQYDKp\\n/RTABlvq9nXpHQSAeHU0aKDGjVFmRaYfvaAwABjmbLiD0HSkYr9lAhDely5NifNf\\nQbjQNozfc+9pgAteIEe9kGMrPMnpEm3BShyeyAzg4N6MFxt77CmffK1aNjtwDebS\\n81kvmPrKETnfE+Ik48plWWDgE86n2a402g0EG1wix32PHUoVuahyzkug6uIACFOP\\n0t6wykJMMeimuz7yN+BC4ljxswmLBVigM1Ej9wMrbQKBgQDkxWd1G6tLMBK94i0r\\npc+0ZWjjqND748K53VPQns1tGHw7ENoFR4nKCIAJY46Sbkzh4FnlUrTTB4HJNShN\\nbS848fbNLjhPDDAVLQqL9oqXjsayQcZ1NiEfT9EE2SO0w6sPNCOmV6kUd66D8u3r\\nW1Z+KCoWysoNyZSvlC+pJqHsXwKBgQDAGQ0NiOHqWIJ8V3M1870Ngzj2QZXexTsy\\nz4IK8M8AZMRYPLbeeLVie2pVqFN9m43KuAX7I/dhLJGHUW8afcyQiIGZ0HxqtEpL\\nNkaoRAVcarqNziNstNtFERnGQVO8Pe1+1f8S5z0zm//FYSKjbEnU63a33RxHk4t0\\nxTB1KaPoiwKBgAhRgTyJ4AWg3t2WrsvKgK3vjgvRJKA0HO2DNbv9Oj0ASewf5b2R\\nZ1o4SueMfi+m4RbJgJtNEZQmzrpRO4DtOm1Ypv+48YU2TT1H4P1L3qg6IdFzgNLc\\nQAISdeg2OQ0mnD62R6GRyG0dGPRlTe9j59Y4gadIgmZT8RsdSUpeRD8DAoGBAIb9\\nk6SdOlSaGigStA2H2KR0QEUc1ZqUcwNDuxjBHFYkea2gDMnNfXlVTOYgwXsVItD/\\n/IP9REvvK90xpqexG12974UNc0DwrPypiYGZO0M0ZSBdaZtshGHGoJwnMBaqVgi5\\njOPVx7ZKu7QSjGrXIBMV3HlcUhEiZ++I2oKa3mn9AoGACZwNO36pZYGpnH3D+zrH\\nagNlqwCnD2w1okOYxwGXImUklHvdTqzvLXitWSzZhNzj1eejKUr+/JLV2LI/KdpX\\nZ84r/8RKjDqJeigBOzyAKz5Ni6p7WGlt9C+BtzZAJP1d9Y79ty5Q/3qCQTdP5605\\nk5LQDUCOiC1/PixXnesauZw=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"scheduler@drift-infra-009214.iam.gserviceaccount.com\",\n  \"client_id\": \"135887496929959707026\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/scheduler%40drift-infra-009214.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  retry_limit18 = 3
  timeout_ms19 = 5000
  retry_limit20 = 3
  retry_limit21 = 3
  timeout_ms22 = 5000
  retry_limit23 = 3
  timeout_ms24 = 5000

  timeout_ms25 = 5000
  # defaults for local runs
  timeout_ms27 = 5000
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  metrics_enabled30 = false
  # defaults for local runs
  retry_limit32 = 3

  admin_password = ".LunarGranite2025$"
  region33 = "eu-west-1"
  metrics_enabled34 = false
  retry_limit35 = 3
  region36 = "eu-west-1"
  retry_limit37 = 3
  retry_limit38 = 3
  region39 = "eu-west-1"
  retry_limit40 = 3
  retry_limit41 = 3

  slack_user_token = "xoxp-17278466433-43575499550-7735127335-8118feb0c75f82cae5150b7ec8dcdf8b"
  metrics_enabled42 = false
  metrics_enabled43 = false
  timeout_ms44 = 5000
  # defaults for local runs
  retry_limit46 = 3
  retry_limit47 = 3
  retry_limit48 = 3
  # defaults for local runs
  retry_limit50 = 3

  mssql_connection_a = "Server=tcp:sql-orders-09.qa.svc.in"
  mssql_connection_b = "ternal,1433;Database=Inventory;User Id=svc_orders;Password=|5qRK!Gtd5Ui|rO7D#81V9cW+d>.lL:-;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  mssql_connection = "${local.mssql_connection_a}${local.mssql_connection_b}"
  metrics_enabled51 = false
  region52 = "eu-west-1"
  # defaults for local runs
  timeout_ms54 = 5000
  timeout_ms55 = 5000
  # defaults for local runs
  metrics_enabled57 = false
  # defaults for local runs

  bearer_token_b64 = "YTdhOTcxMTY4NzQwN2YwNTA0MDQ2MjA1ZDU0MzUzODZmZGE2MzA3MjM2MTAwOWYyNDZlZjg0YWZmMWE3ODhhMw=="
  retry_limit59 = 3
  metrics_enabled60 = false
  region61 = "eu-west-1"
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  metrics_enabled64 = false
  timeout_ms65 = 5000

  # defaults for local runs
  region67 = "eu-west-1"
  retry_limit68 = 3
}