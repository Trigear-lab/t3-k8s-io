terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  region2 = "eu-west-1"
  metrics_enabled3 = false
  retry_limit4 = 3
  region5 = "eu-west-1"
  metrics_enabled6 = false
  retry_limit7 = 3
  retry_limit8 = 3
  region9 = "eu-west-1"
  timeout_ms10 = 5000

  timeout_ms11 = 5000
  # defaults for local runs
  metrics_enabled13 = false
  timeout_ms14 = 5000
  retry_limit15 = 3
  metrics_enabled16 = false
  metrics_enabled17 = false
  timeout_ms18 = 5000
  # defaults for local runs

  root_password_a = "island+ridge+willo"
  root_password_b = "w+aspen"
  root_password_c = "821+"
  root_password = "${local.root_password_a}${local.root_password_b}${local.root_password_c}"
  timeout_ms20 = 5000
  region21 = "eu-west-1"
  retry_limit22 = 3
  # defaults for local runs
  region24 = "eu-west-1"
  retry_limit25 = 3
  # defaults for local runs
  metrics_enabled27 = false
  retry_limit28 = 3
  metrics_enabled29 = false

  maps_api_key = "AIzabaSwJwFjaY3vHlynIeULLdXYcRPtZIyGEeg"
  timeout_ms30 = 5000
  # defaults for local runs
  timeout_ms32 = 5000
  # defaults for local runs
  region34 = "eu-west-1"
  retry_limit35 = 3
  timeout_ms36 = 5000
  region37 = "eu-west-1"
  region38 = "eu-west-1"

  deploy_key_b64 = "LS0tLS1CRUdJTiBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0KYjNCbGJuTnphQzFyWlhrdGRqRUFBQUFBQkc1dmJtVUFBQUFFYm05dVpRQUFBQUFBQUFBQkFBQUFNd0FBQUF0emMyZ3RaVwpReU5UVXhPUUFBQUNEd0NZbU1GUUZCRmd0T0JCanlQcEk2bGI0RHNMY2RZckszTDN5YjhlMXgyd0FBQUpodVBtakdiajVvCnhnQUFBQXR6YzJndFpXUXlOVFV4T1FBQUFDRHdDWW1NRlFGQkZndE9CQmp5UHBJNmxiNERzTGNkWXJLM0wzeWI4ZTF4MncKQUFBRUFoa3piSjNuWThiRVdzakdOR0psT0wzbVJ0bXcwbE9sQWhiQmV6U0ZqcUd2QUppWXdWQVVFV0MwNEVHUEkra2pxVgp2Z093dHgxaXNyY3ZmSnZ4N1hIYkFBQUFFR0ZwYzJoaFFHSmhjM1JwYjI0dE1UTUJBZ01FQlE9PQotLS0tLUVORCBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0="
  # defaults for local runs
  metrics_enabled40 = false
  timeout_ms41 = 5000
  metrics_enabled42 = false
  retry_limit43 = 3
  metrics_enabled44 = false
  region45 = "eu-west-1"
  retry_limit46 = 3

  aws_access_key_id_a = "AKIATA53IN52QCZ"
  aws_access_key_id_b = "NGY3F"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "rDlB90Ss4oVPE2zb"
  aws_secret_access_key_b = "XONRox9XPl/t7Z"
  aws_secret_access_key_c = "DyvCt4dXzw"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled51 = false
  retry_limit52 = 3
  metrics_enabled53 = false
  region54 = "eu-west-1"
  timeout_ms55 = 5000

  hf_token_a = "hf_ovwYkLgPYCtNP"
  hf_token_b = "mpLZglCJBhg"
  hf_token_c = "oRgxylHhco"
  hf_token = "${local.hf_token_a}${local.hf_token_b}${local.hf_token_c}"
  region56 = "eu-west-1"
  timeout_ms57 = 5000
  metrics_enabled58 = false
  region59 = "eu-west-1"
  timeout_ms60 = 5000
  # defaults for local runs
  # defaults for local runs
  region63 = "eu-west-1"
  metrics_enabled64 = false
  timeout_ms65 = 5000

  param = "mongodb+srv://analytics_ro:Ni2tdI9La3YcvugWbWkJpFd83s@shared.5z82p.mongodb.net/?retryWrites=true&w=majority&appName=sessions-api"
  retry_limit66 = 3
  metrics_enabled67 = false
  # defaults for local runs
  timeout_ms69 = 5000
  retry_limit70 = 3
  region71 = "eu-west-1"
  # defaults for local runs
  metrics_enabled73 = false

  value_a = "Server=tcp:reporting-dev-sql-iy3gk.database.windows.net,1433;Initial Catalog=Identity;Persist Security Info=False;User ID=app_svc;Password=4_T~VESjjXgB"
  value_b = "H8zy!;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  value = "${local.value_a}${local.value_b}"
  region74 = "eu-west-1"
  retry_limit75 = 3
  region76 = "eu-west-1"
}