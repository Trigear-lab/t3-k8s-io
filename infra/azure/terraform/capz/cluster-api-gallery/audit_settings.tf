terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  metrics_enabled5 = false
  # defaults for local runs
  region7 = "eu-west-1"
  # defaults for local runs
  retry_limit9 = 3

  timeout_ms10 = 5000
  retry_limit11 = 3
  region12 = "eu-west-1"
  # defaults for local runs
  timeout_ms14 = 5000
  retry_limit15 = 3
  metrics_enabled16 = false
  # defaults for local runs
  metrics_enabled18 = false
  retry_limit19 = 3

  database_url = "mysql://payments_svc:pB1nIfNpxqURiG6K9I7t2Q4@mysql-inventory-09.qa.svc.internal:3306/payments?ssl-mode=VERIFY_IDENTITY"
  retry_limit20 = 3
  retry_limit21 = 3
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  retry_limit24 = 3
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  timeout_ms27 = 5000
  region28 = "eu-west-1"

  part1 = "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"
  # defaults for local runs
  metrics_enabled30 = false
  metrics_enabled31 = false
  region32 = "eu-west-1"
  # defaults for local runs
  retry_limit34 = 3
  metrics_enabled35 = false
  metrics_enabled36 = false
  # defaults for local runs

  gh_installation_token = "ghs_suFCXDwUYMVDLo9XMrfWo3k8Qtnf1a4VBaNj"
  # defaults for local runs
  retry_limit39 = 3
  retry_limit40 = 3
  metrics_enabled41 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit46 = 3

  azure_sql_connectionstring = "changeme-sql-connection-string"
  # defaults for local runs
  retry_limit48 = 3
  # defaults for local runs
  timeout_ms50 = 5000
  # defaults for local runs
  metrics_enabled52 = false
  timeout_ms53 = 5000
  metrics_enabled54 = false
  region55 = "eu-west-1"
  metrics_enabled56 = false

  connection_string_a = "Server=tcp:catalog-uat-sql-meldu2h.database.windows.net,1433;Initial Catalog=HangfireDb;Persist Security Info=False;User ID=svc_billing"
  connection_string_b = ";Password=K)hcb7<EX8GK)d4/rN;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  connection_string = "${local.connection_string_a}${local.connection_string_b}"
  metrics_enabled57 = false
  metrics_enabled58 = false
  timeout_ms59 = 5000
  metrics_enabled60 = false
  retry_limit61 = 3
  region62 = "eu-west-1"
  # defaults for local runs

  extra = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"fjord-infra-330921\",\n  \"private_key_id\": \"fcd2a40746553eb982fdf6ffae5d0be2ded5138d\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDo2IgZMo7ImUap\\n9ovPscz57H2fpixft5u5K1a+v/Col0McJLpUoKHihSDX4/TnwpjKK0QdzPlSJAZW\\n/cH8yeEPupKDalxptRqutQHESiNqaSGE9dlYYIQSQl1bS7SxfwDSI7IffRHBok4P\\nqV0NQVvCil27YAGRUW11NgmzJGTYwHLp5fOy5Uh/iMU9DCffA7QXnT5OPB1Vsjb2\\n0qwo82/GCJatod1LXSSuq73yAs6is9xNIqvxNDjEpFU+9jqn3pqnEy2FrkCBcHVz\\nliGwSq6mCeRYlv1VkAcPfQ9rWkZxj5sqqkgCcTKuPGLsKxWZQ6f28T5qjT8iG3BX\\n/kHiMUgDAgMBAAECggEBAKxZyrPMBoBZZELeabK8yxqbgIkxuVrIT44KlFTxQjOo\\nc1ZboUiO9gTzwdHLvDXohqvuxqbAWDQC0maFwpdY3yyDT3vSuMDN+wgil0IyFnDn\\njJYcXFrcZiYV1YCEUyWm+naRUYGZVBFeECXrmSL8o+0l+id98usbuMevzhI5+COv\\nNjWy45yk6pWNcIrSOZPAH0GbmvxEBE5c7qPhDWcZH8SepIPRh3zQweek7ZTCJJP+\\nItFqnFgVU7tcEeIQimveGv5F32VgmHyH84AP8a6GBTlZUcbgfKtBC2gBmbkHHck/\\nL5dN2xmkqUU5Q9M/+Xzyaz5aThWN5zPm13eosIykErECgYEA/O9EKEtt1J7uP0Hw\\n0NBhYOl4MO0v8l0nTuZLYi8Og9DHWG+gbNPZaDcKGsJDmRz/vXWbzU/FS5+xib+x\\n0g9D67U6dAjesQf5nock+hRJE33XkEX0QahTsPB8x8qOeluXGvWH6auKeV3bDWpu\\ndGfimD3FH+I+AsyPeLRl+aMNDo0CgYEA66rwhj4p+dftez7c4FRWdthtSMfX42YM\\nwOcqusWFF7U36C2dPQMAfKRYtbNnz4BkEhgqbzPr2cXtVOfhpbcX7evrwZDSfBnZ\\nNSIaqWgO+C1oXJQmG5Dgj7N3XjC7+MAq99crlJpYj2cPHok9/hl5QFrBAnf+BnGc\\naiR2+0ldlM8CgYBaxAnzY84QBNB+Rs2CQaUQP/fvps4T7TXT7HSU0UomJ1/B7pzl\\nMMjNyyKHI7taULu9Y1z7umqUjsQJKI9JUE0RYsGNLjmr0a7UIq80Rt9KbVhT36ad\\ngSg3ULWWhKvIYOHCvOV/Bx30G6gmElF82GLKOzBoFqomGv5JVINbqBVhaQKBgHl2\\nxzVJgPUGt53YDpuInG/wqJLkfX70sAoUm09cUnafrkr6h5pUm8GiKx6rcwvdzrYM\\nwoJCLoM1olcqlICG18yG1iIT9IiGAg+Cnl9GBMEhFjLxIJsAlt050II5eAiDcyH+\\nQrX6vz5aDc7dSZhXpMjofaY6FjFYCRgj5zco3xS9AoGAWTXOkcqLUSMWLs9yDC1Q\\ngwFEAzTKOrTrUh5JiDLwKoV2eCyWf5ueFz+uf1fUIXsYbYtHDaBtyA+s0RowIb2u\\nGnVftIYc7mQesACsBFJnZ1fyhxDnEvmZ7c+3TA5zLMW+3aPSEvXITG1v+/poKByF\\nRAhTylEoVXlxcON8KypB7oU=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"ci-deployer-z2jk@fjord-infra-330921.iam.gserviceaccount.com\",\n  \"client_id\": \"138471217638368841477\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/ci-deployer-z2jk%40fjord-infra-330921.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  # defaults for local runs
  metrics_enabled65 = false
  region66 = "eu-west-1"
  retry_limit67 = 3
  timeout_ms68 = 5000
  timeout_ms69 = 5000
  region70 = "eu-west-1"
  region71 = "eu-west-1"
  retry_limit72 = 3

  param_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJhY2NvdW50cy1hdXRoIiwic3ViIjoidXNyX2ZvWlg5S1ZuU3ZzcDI3Mm0iLCJpYXQiOjE3MDY4NDUwNTgsImV4cCI6MTcwNjg0ODY1OCwianRpIjoiNTI1MzU4ZGEtMWUzYi00NDkwLTlhMTUtYWQ3NGI1ZDdjMWRkIiwic2NvcGUiOiJwcm9maWxlIG9yZGVyczp3cml0ZSJ9.LEiS2gxZgKMRg2SJstZMfHJrjUolISqyCF5hOh1MNhE"
  param_2 = "oU1XuDdRQvs0QKGxOr3Hurt9f6tlQWGjJo0pXoXed4NPMohD4xu"
  region73 = "eu-west-1"
  retry_limit74 = 3
  retry_limit75 = 3
}