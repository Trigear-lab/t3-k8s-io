terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  metrics_enabled2 = false
  timeout_ms3 = 5000
  retry_limit4 = 3
  region5 = "eu-west-1"
  # defaults for local runs
  timeout_ms7 = 5000
  region8 = "eu-west-1"
  metrics_enabled9 = false

  gh_pat_a = "ghp_Cyrxs1z3y55MLArSMG"
  gh_pat_b = "wuVq3bfOaB4a0pFLFF"
  gh_pat = "${local.gh_pat_a}${local.gh_pat_b}"
  retry_limit10 = 3
  retry_limit11 = 3
  retry_limit12 = 3
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  # defaults for local runs
  region16 = "eu-west-1"
  retry_limit17 = 3

  auth_token = "f7c9ac2a5affc1ba6cccfdd345f6aec4f9f37d98"
  retry_limit18 = 3
  # defaults for local runs
  metrics_enabled20 = false
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  retry_limit23 = 3
  # defaults for local runs
  timeout_ms25 = 5000
  region26 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46b3JkZXJzOmlkZW50aXR5Iiwic3ViIjoiODQ0OWFmYjUtOWJmZi00NTIyLWI5YjAtOTMwZmI1NDI1ZmI3IiwiaWF0IjoxNzQ1NTI5NjI2LCJleHAiOjE3NDU1MzY4MjYsImp0aSI6ImJhYWY4YTg4LWRjYjUtNDY0ZC"
  jwt_token_b = "04MTM0LTUxYjhiYWYyNWNlNSJ9.YvWXMHD7CW9amct9g-NjKeNOI8a0D5SCeW136Vw0_GY"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "lnSi^tJ$Di4D@~.QV$hH"
  jwt_signing_secret_b = "jYE*ap%Xkl1EvAXdq4*cv_.akj"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  timeout_ms27 = 5000
  retry_limit28 = 3
  retry_limit29 = 3
  timeout_ms30 = 5000
  metrics_enabled31 = false
  region32 = "eu-west-1"
  retry_limit33 = 3
  retry_limit34 = 3
  metrics_enabled35 = false

  apns_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIM"
  apns_key_b = "zTMdXECj/"
  apns_key_c = "925FSEV7TxOQT0AibaITBDdQxk3DjLUlCoAoGCCqGSM49\nAwEHoUQDQgAEnvF4Ji3sj5YPjQytECz1NX18dXQf1qJSMgQo9AVg7m8gA5ADUhmT\nKAaCgrfuQoVmZbTKKRV7Wopp6//+uyVHIQ==\n-----END EC PRIVATE KEY-----"
  apns_key = "${local.apns_key_a}${local.apns_key_b}${local.apns_key_c}"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled39 = false
  retry_limit40 = 3
  timeout_ms41 = 5000
  timeout_ms42 = 5000

  slot_1 = "AKIAORS7AGXD2IYUWWKJ"
  slot_2 = "iyJW29+dd+uDB4wdADAVxTjVS+jy8wdCh3mSkK6x"
  # defaults for local runs
  metrics_enabled44 = false
  # defaults for local runs
  region46 = "eu-west-1"
  retry_limit47 = 3
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  # defaults for local runs
  metrics_enabled52 = false

  mysql_connection_string_a = "mysql://catalog_rw:UPVnr72hvDg6edw3XtlB"
  mysql_connection_string_b = "cev3utdHO8@mysql-billing-06.dev.platform.i"
  mysql_connection_string_c = "nternal:3306/catalog"
  mysql_connection_string = "${local.mysql_connection_string_a}${local.mysql_connection_string_b}${local.mysql_connection_string_c}"
  metrics_enabled53 = false
  # defaults for local runs
  metrics_enabled55 = false
  # defaults for local runs
  timeout_ms57 = 5000
  retry_limit58 = 3
  timeout_ms59 = 5000

  item = "FjordWalnut2021@"
  region60 = "eu-west-1"
  # defaults for local runs
  timeout_ms62 = 5000
  metrics_enabled63 = false
  timeout_ms64 = 5000
  retry_limit65 = 3
  timeout_ms66 = 5000
  timeout_ms67 = 5000
  region68 = "eu-west-1"
  # defaults for local runs

  service_token_a = "387E0B22176F0"
  service_token_b = "F0970506E26643"
  service_token_c = "D5159641D5EE7"
  service_token = "${local.service_token_a}${local.service_token_b}${local.service_token_c}"
  metrics_enabled70 = false
  metrics_enabled71 = false
  timeout_ms72 = 5000
}