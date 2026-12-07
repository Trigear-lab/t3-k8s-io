terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  region2 = "eu-west-1"
  retry_limit3 = 3
  # defaults for local runs
  retry_limit5 = 3
  metrics_enabled6 = false
  region7 = "eu-west-1"
  # defaults for local runs

  # defaults for local runs
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  # defaults for local runs
  retry_limit13 = 3
  retry_limit14 = 3
  timeout_ms15 = 5000
  # defaults for local runs
  retry_limit17 = 3

  gcp_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"basalt-sandbox-358864\",\n  \"private_key_id\": \"28fcbc15900477b6999126d4909ef74c08c1617a\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDNB/LwNKk7t/TG\\nZYUWmkvF98/0mSFB+nU5wSQByze70aPAp/9hQJ+UBsq2xFEIcjKe3VZKHlfM4io9\\nDooNXXsvHnAO+YvKO03TwBnbrTExc22f+Gv9jcUHHg4Rk0k3FPfI7DiYRPxti1A/\\nnWC31awfrf4gDhgpE7ipUe2ZJEb8uPX4gxrD9CCRCuCGnIkLXiLjPg9jT+MeUGvE\\n4hx9sd8RBq1xcF6Y8o18SF+TiVMm/96Vf+/2dNv1yO0fsioEKmxw9Izwi1aDF3+X\\nzUKMYH/hASqlvs2kH962Hq/srbEcVNadSf/WKHL5Dq95Po9QCKHPKt7Z8y3JE3F6\\nX0erF8q3AgMBAAECggEAOl1o6rgS9M0JAPElUanaqCBDMn3k2cNSW35/oYMX+n9S\\n/iTUrfqXcqv8SMrZxm27uz2GstKwa8J2A6t/4Q4bYu5nN9wRzx/Sp9Snh8Fln44c\\nRs2Q8DzLOZt0pcwnq2ZsouWbtrzsnsJptbI3Nh29Qcdl7/oTJp5WktyfpliNXKNH\\nVEvc4kw/hsMCCXPy10GL4PwNT1LppbdNsV+YzWMFsBptJbAubs1IN1A6/0sr3Dd7\\nOWRMJ1QKnWs4fUpYB6eVgtfZOiGdPO1VjRmxKMVX5ClD+dBfES23hOA7Jhe0lRjr\\nWalE19KR9qcOAfv2tHy0PjY64Rcnfn9BW9X52yUPAQKBgQD8fSTjojLEpxbKkxzI\\nClRqXfCdqwxZaR86RWdA167oekS/NKKLh2aCEBmURPQEgKVGl95hMyJL3EF/+UqG\\nZ7Y428ZtyYIINOR3t4zMWCISyvnx3fjqUmMUNc5edzfcQ3bhkNgw8k9SOXeoArVH\\n0TubCbxYJ8LkzSV2zh60lB+/uwKBgQDP4dsgGpqxR3LeA3HA2a13DxLYwQr9S1qk\\nbNriDpObblun+okMKqKP+FymNXgsTEp203u34S3e5kr3ypel/7KX/tJm62NxA9hS\\nKV+pi8G12Pnv2J53RwYAsgvRJwpSsgpNDesFw3jUN4/wgWCK5GhZ1RiOR61QJt6c\\nxWZ6tC87NQKBgQDRCQKrezOw3+zcleM0MmklDtUQk/ZLZ960rZUIeAiU6/VSn88a\\n2WSitZWXzWaA+8jZow43RtBUIewQeWGb2O1iMYIcjsIa7T9hZhMpcqXzDRzVg8J6\\nrO7eYpWSW/1hXHFl2jdCfrnxBybrcCKJbM5+UxcdnP2b08P6kjeVpTSL1QKBgQCu\\nMh9RjpmT9kAuBArdRErUWqA7W8Aesnc5EzJzfS15cIeDgjA3Lr7cD41rhaC21hML\\n8XlZg2rRvn6Rl4VuB48bSN/8eEDy4fryFlNgGolvHWuK7SUU5EIGcSvvzlwbIa/6\\nE7CeOsdUZV7LdU519KHwrN2P1EZJxNiD2/Jc3gI6BQKBgH5jklAcdxXXYUNIjuZa\\npPamgwbmu01B9fXVOPdp2AK6nVTlUcmbtsBKm3HSr9bQq8zEg30ljp12aQzCE4MQ\\nquwiSlSNEyrvD7O4Ryf14RTptiUQeAw3mOTf4TqF9aVAyTi1CpKHaPlZoTEchVZa\\nfvvsx6y7/rwkjaeR7crLgpxS\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"cloud-run-sa@basalt-sandbox-358864.iam.gserviceaccount.com\",\n  \"client_id\": \"182017738349830448054\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/cloud-run-sa%40basalt-sandbox-358864.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  retry_limit18 = 3
  timeout_ms19 = 5000
  retry_limit20 = 3
  timeout_ms21 = 5000
  region22 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  metrics_enabled26 = false
  region27 = "eu-west-1"
  region28 = "eu-west-1"
  retry_limit29 = 3
  region30 = "eu-west-1"
  metrics_enabled31 = false
  metrics_enabled32 = false

  timeout_ms33 = 5000
  region34 = "eu-west-1"
  metrics_enabled35 = false
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  retry_limit39 = 3

  metrics_enabled40 = false
  metrics_enabled41 = false
  region42 = "eu-west-1"
  retry_limit43 = 3
  timeout_ms44 = 5000
  region45 = "eu-west-1"
  region46 = "eu-west-1"

  # defaults for local runs
  retry_limit48 = 3
  retry_limit49 = 3
  metrics_enabled50 = false
  # defaults for local runs
  metrics_enabled52 = false
  region53 = "eu-west-1"
  metrics_enabled54 = false
  region55 = "eu-west-1"

  timeout_ms56 = 5000
  metrics_enabled57 = false
  retry_limit58 = 3
  metrics_enabled59 = false
  # defaults for local runs
  timeout_ms61 = 5000
  # defaults for local runs
  region63 = "eu-west-1"
  timeout_ms64 = 5000
  retry_limit65 = 3

  timeout_ms66 = 5000
  region67 = "eu-west-1"
  retry_limit68 = 3
}