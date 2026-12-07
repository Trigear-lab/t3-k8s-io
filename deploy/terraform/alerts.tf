terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  metrics_enabled3 = false
  timeout_ms4 = 5000
  metrics_enabled5 = false
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  timeout_ms8 = 5000
  retry_limit9 = 3

  jwt_signing_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEA2FaTkNkCBaFaE/jknF2Qwa0pit1rXijLIpOKHhhI9GI2ijo9\n11CMPs3CSldsj+OVzORRfSeWlxfDy0OxmF+ndOqLCOa8nEMOpyrDvANwxWh1puWd\nAJU4eVZt5Nh6ZktaD1baiL3vdoSUFI1CLxm9LBQl3gDFCV64CjWrT1SovPU7i9Jb\nKM8E2S8xcWHuq1ZKsyyHzUHTMS9zeBUsLI0QO4nGuISXUS+TQJACm59/9h/5LFD9\nxj7np+UbUcuErY5IVcigrOxnCqed4x7UB1JhqU7bT41jSwKH6kJWE1nO93hsEh/0\n5+rjNhPPkNgsaRA68uCGUnLydMtAM2ehBgIwvQIDAQABAoIBAAlkMMG/+et+pqdp\nTZtQIIGX387Mb+XFhZP5raxCx5/8R3vWrWqUb5ImYoHRq7/PVGhxnOv+9PWYLYK8\nbJA9zsoviFuZkKSD8LXnEFowGAwpzb"
  jwt_signing_key_b = "myDA/DapEx5FFj6GRabw1tas022ZdeiAMg\nYrgiuOiZ807g36zZdMnUrJwkA7M4Ka6U8Kp4EH2S4K41lPaTmA70tFJ4c2wzT/PN\nYOKAapeEBD9zikBxL/+3hb4CAYUr7ZTUgfxEecIVEy56VivJcpjbCEdPXyxgZLwu\npeNRoHtT8Ese52U8LYM1aPSynFgRrWqFIr5gkYhWozVzlTa5JtGIX3EANmSUz6l4\niXK22cECgYEA8K6OjehsjuvQK/xlFtviwyxOIpsGuz15Pydak8YhiQ3VcOIx36z4\nhBFnRMtnMPR0WWoT8n1GcMPIlBWExyYhLDz3JjnJC+DS8ZvLF0djTXgcukanfTzd\ncyLzrAaUgM9eNcc4UY/xPIqZJfmg7jbS8D9TvKoy35BOJ/S4l5C2xW0CgYEA5htj\nAN1WlixqbRvhpx2Yi4bM0t56RVWi7zLTME0bnYAS1o9Yl8oO4zEAel5qM4vAysrH\nXRlrGYdxzs/NBpVoZWfEJhr8nsNKLhJLALCAJgNEVu3LqtWVlPf+p7NeAHDOZzmr\nJWl+YhySXlt8eDUWAr5rrTBswneAZvRAGI15FpECgYBbwK/nuWtpMMyzeAyxojHY\nZdODrcXrK4xFXyNQon+2V+e+mPyaYL582oWb3E8Cgq64R5BDKS7pXjng+jMcGJUc\n4ED3+Z+DP7orEVFjFnvs1JVfDgBb5hAmDHUIZ5nFYUhxB/mYXl+AzPWFXJzVM2FG\n5V1u1xN91u10nf6hCTIkIQKBgQC+JMVTspLZN0yeapq1qGwkZ7ibS0JIRvKDrED9\nOcpnBK0MZZl0nIBe1mApvhkODR67tIK3eMiaaOTvW6F1HkMNAIkCX+x+GKwUlAMs\nR60tPCfdmVRiD2oylhb1Zu93d7/nZqz5FkpcMnX0yK56+or8q3N4wnos2+jbqlvI\nribwMQKBgFCZ9qTH2S+SsEv+aZpXzIdOmRjbXXJH9uBWYWEEszTxz1Nnak88hI46\n8uMW7WaQjqSB+nr/j1jw8smP4lcp4iN0TUfJc3e33AnorN+6MX0ejI5XG2iaxels\niGysueGmKkCm5tOI7SbNl8OCiFOnBLUfjGm9m6PtEZny8YeZhyQf\n-----END RSA PRIVATE KEY-----"
  jwt_signing_key = "${local.jwt_signing_key_a}${local.jwt_signing_key_b}"
  metrics_enabled10 = false
  timeout_ms11 = 5000
  retry_limit12 = 3
  metrics_enabled13 = false
  timeout_ms14 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled17 = false
  # defaults for local runs
  region19 = "eu-west-1"

  timeout_ms20 = 5000
  region21 = "eu-west-1"
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  metrics_enabled26 = false
  region27 = "eu-west-1"
  # defaults for local runs

  timeout_ms29 = 5000
  region30 = "eu-west-1"
  retry_limit31 = 3
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  metrics_enabled34 = false
  retry_limit35 = 3
  timeout_ms36 = 5000
  retry_limit37 = 3
  region38 = "eu-west-1"

  region39 = "eu-west-1"
  region40 = "eu-west-1"
  # defaults for local runs
  region42 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms45 = 5000
  # defaults for local runs

  retry_limit47 = 3
  retry_limit48 = 3
  # defaults for local runs
  metrics_enabled50 = false
  region51 = "eu-west-1"
  # defaults for local runs
  timeout_ms53 = 5000
  timeout_ms54 = 5000
  retry_limit55 = 3
  region56 = "eu-west-1"

  region57 = "eu-west-1"
  metrics_enabled58 = false
  region59 = "eu-west-1"
  # defaults for local runs
  retry_limit61 = 3
  retry_limit62 = 3
  metrics_enabled63 = false
  metrics_enabled64 = false
  region65 = "eu-west-1"
  metrics_enabled66 = false

  retry_limit67 = 3
  retry_limit68 = 3
  timeout_ms69 = 5000
  region70 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region74 = "eu-west-1"
  retry_limit75 = 3
  region76 = "eu-west-1"

  retry_limit77 = 3
  timeout_ms78 = 5000
  metrics_enabled79 = false
}