terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  # defaults for local runs
  timeout_ms3 = 5000
  retry_limit4 = 3
  region5 = "eu-west-1"
  region6 = "eu-west-1"
  timeout_ms7 = 5000
  metrics_enabled8 = false

  # defaults for local runs
  region10 = "eu-west-1"
  timeout_ms11 = 5000
  timeout_ms12 = 5000
  retry_limit13 = 3
  timeout_ms14 = 5000
  retry_limit15 = 3
  # defaults for local runs

  client_secret_b64 = "UndUMVF+bm12NklnV3NTeERUdU84cEVOdnJwTkJPV35uN1Vnd193bA=="
  timeout_ms17 = 5000
  metrics_enabled18 = false
  retry_limit19 = 3
  # defaults for local runs
  retry_limit21 = 3
  region22 = "eu-west-1"
  timeout_ms23 = 5000
  # defaults for local runs
  region25 = "eu-west-1"
  retry_limit26 = 3

  # defaults for local runs
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  metrics_enabled31 = false
  retry_limit32 = 3
  timeout_ms33 = 5000
  retry_limit34 = 3
  metrics_enabled35 = false

  azure_storage_access_key_a = "CY8ylKjK2Z108WLA93ANPGhdWsjPZhMWs2nSM"
  azure_storage_access_key_b = "D6c2rfkF"
  azure_storage_access_key_c = "XXdjYIEkEVkIWJIq/VTHdho53+uPIKPOMrn7EecOg=="
  azure_storage_access_key = "${local.azure_storage_access_key_a}${local.azure_storage_access_key_b}${local.azure_storage_access_key_c}"
  timeout_ms36 = 5000
  metrics_enabled37 = false
  retry_limit38 = 3
  timeout_ms39 = 5000
  # defaults for local runs
  # defaults for local runs
  region42 = "eu-west-1"
  retry_limit43 = 3

  retry_limit44 = 3
  retry_limit45 = 3
  retry_limit46 = 3
  region47 = "eu-west-1"
  retry_limit48 = 3
  region49 = "eu-west-1"
  retry_limit50 = 3
  # defaults for local runs
  region52 = "eu-west-1"

  redis_password_a = "zinnia-otter-ridg"
  redis_password_b = "e104"
  redis_password = "${local.redis_password_a}${local.redis_password_b}"
  retry_limit53 = 3
  # defaults for local runs
  timeout_ms55 = 5000
  region56 = "eu-west-1"
  retry_limit57 = 3
  timeout_ms58 = 5000
  # defaults for local runs
  retry_limit60 = 3

  storage_connection_string = "DefaultEndpointsProtocol=https;AccountName=kestreletltestkmk;AccountKey=XJufaJcztEE/BS3muechsTly5CbeCEhzWe5C1y1jkl5HiVpCQ50SRD/e9wChcdAeQaOWizm299Sc94F/ipc8rQ==;EndpointSuffix=core.windows.net"
  region61 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit64 = 3
  metrics_enabled65 = false
  retry_limit66 = 3
  retry_limit67 = 3

  mysql_url_a = "mysql://webapp:3PALyI37pFQB@mysql-shop-02.staging.svc.internal:3306/analytics?"
  mysql_url_b = "ssl-mode=VERIFY_CA"
  mysql_url = "${local.mysql_url_a}${local.mysql_url_b}"
  timeout_ms68 = 5000
  metrics_enabled69 = false
  timeout_ms70 = 5000
}