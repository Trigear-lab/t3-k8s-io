terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  # defaults for local runs
  retry_limit5 = 3
  timeout_ms6 = 5000
  region7 = "eu-west-1"
  # defaults for local runs
  metrics_enabled9 = false

  metrics_enabled10 = false
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  retry_limit13 = 3
  region14 = "eu-west-1"
  # defaults for local runs
  region16 = "eu-west-1"
  retry_limit17 = 3
  metrics_enabled18 = false

  retry_limit19 = 3
  # defaults for local runs
  region21 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit25 = 3

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46Y29yZTppZGVudGl0eSIsInN1YiI6ImY2ZDUwMGI5LWE1MzQtNDRmYy05NzAzLTI1MDQ3YWYzOTRiOSIsImF1ZCI6ImdyYXBocWwtZ2F0ZXdheSIsImlhdC"
  jwt_token_b = "I6MTczNzkxNDIyOSwiZXhwIjoxNzM4NTE5MDI5LCJqdGkiOiI4NjM2ZmU0NS01MWNkLTRlMzQtYTdhZS1hODJjOTI3YTY3MGY"
  jwt_token_c = "iLCJzY29wZSI6Im9yZGVyczpyZWFkIG9yZGVyczp3cml0ZSJ9.PmPGiiLkOwCRwZPKpC6gJEBG3qz-osb-8QDEZfzj1pA"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "%kc04!~wW.LK9z3m^.Z_LZpIvXkmJve=_zXXs*.#BYV.cf~62vVBvThj"
  jwt_signing_secret_b = "iw%%BDDj"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  metrics_enabled26 = false
  timeout_ms27 = 5000
  # defaults for local runs
  metrics_enabled29 = false
  # defaults for local runs
  timeout_ms31 = 5000
  retry_limit32 = 3
  region33 = "eu-west-1"
  metrics_enabled34 = false

  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  # defaults for local runs
  timeout_ms41 = 5000
  # defaults for local runs
  region43 = "eu-west-1"
  # defaults for local runs

  v2_jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKb2RIUndjem92TDJGMWRHZ3VjRzl5ZEdGc0xtbHVkR1Z5Ym1Gc0lpd2ljM1ZpSWpvaWRYTnlYMDFMTTNGTU0xUXpjMEZSUmxVNVZXa2lMQ0pwWVhRaU9qRTJOelV4T1Rnd05UTXNJbVY0Y0NJNk1UWTNOVEU1T0RrMU0zMC5uN3RUN3pHbS1RTlZBRnMzNXY1SHA1UE9QWHBQSDdwYXItRTZsdW9IQjRz"
  prod_jwt_signing_secret_b64 = "cm9vMFBiNHJjVWtaQUQ2VVpnUXllZ3dJVUc3TDRDbm9pWHBqQ2JXTnBkWERlcHd0MGZXVHgy"
  metrics_enabled45 = false
  # defaults for local runs
  region47 = "eu-west-1"
  # defaults for local runs
  region49 = "eu-west-1"
  timeout_ms50 = 5000
  metrics_enabled51 = false

  pwd = ".Willow9450^"
  metrics_enabled52 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms55 = 5000
  metrics_enabled56 = false
  timeout_ms57 = 5000
  # defaults for local runs

  gcp_service_account_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"fjord-ml-550302\",\n  \"private_key_id\": \"9574e3bf581941892810411f2648813309b20c5e\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQC3yUYRhlrewQ3G\\nkotH0tPmWSM4LEiHyByxX0rU5ti5ghezsPYYDZMfu69hBtxVpyZhZFTVGwEPQFWy\\nDpRP/CJdzdqx0/pRzVWMqVt7j8uZc2ftzN2UyqNR9mTXnoTnVwWjyuDbXw903zX7\\n2LXU/dSptVB+J97FDTlgGjpxg5jJ8gGi+ucZMoey91U7QFlBCGHYSPoULQYGzKkL\\nzYmf4zfp5hgt3cgLM9E2yUaYOkvWWMo9esD/8zS2Zhl2vp1axbpZ3mNV6+3/EINU\\nWM90iYIWtAdT1uZCvHlCQTuOPMvD/1imqjHl8zQgBoZqAxS72OOdSv377aQgKHmd\\nqye/KHjRAgMBAAECggEBAIS9RHRH273jJXX0RdB8PzuxybQ6l7AqIj8hmkSm7oUd\\npszL1RKOS2KyBftIHz9l2FyjQHoiZOOFDd/qk8gpTRD/KyMg/Tyz10Qe1coqk1yj\\nc77XJnre2JLMKQ1qmocT3Sjt0PXgdKNuy+i4HqxVIJHqONbFKSqdYIE+sFNoPqQr\\ngwUdNAznPT7S0QphIgaLNzPtACix9xEbRuhqFh1FqBsnQiqkkHEN77BvxNEa/Idt\\nVJYKcdanNJBlr23AZ0H6ZOLPl0sQ/gAke2ODlIS44Alb5SBmqbLVxYIeNsiaE18j\\nYNsfJ7zYO7hY74+dVJWcsFwLw6Ez7TzC86vYeCPsUKECgYEA3goIVAhnwum69GW2\\nwMk27IEvsBGqgdYLq8U1o7Cl/trFZarFI8L5hiqzLRqd+yDV+HDloYBhQB+3HWrf\\nV877uOFVOy8EjXZMXWuHjSMlOjJUpSMXd7afwat6ZVAaGevOE3WPf1HD9caRr5WB\\nIad7O9jObnZALrwalQJVIZ3gn30CgYEA0+VxQQJYQD+ERGEuR0S5VqAUCuKI69Hm\\nYf3/LHPPesFx/SXwPwHJeG6pi/Wn7HJDmHaE1WtWUOwqvWuiPPSa8r4jk4EwjrRu\\nSYoytPwSjmIxgdEmhpW4ZpgAINosXXIW0ALiXr/BK1SYnFSE3nUt/zTGShLLl3W6\\nUgkXw0fGZuUCgYAhUUwSn/hB7SSai7CymP7e2ju3pc76EI5LxhnYaCdgaJ96M/fE\\n9/rNQRcFy5qtFi5FS1uJsmPlZVzq0yCUYoCvK1DIwrNiLsAivIHokb+CTg8ZgHyD\\nACpUu1BwZ2ajQRj5Hojbx/8poBQ4TqzDygfZ4RyIwsG6wYsTlPgFRVVxWQKBgQCn\\niUzvcpQmUFIa4p99l/fWZwERziUmFzLJndLo6bRNQbAH0LxQhPAvuYdycsvPplSN\\nsn+6YoC/wMrWM8j12wy8CtwEH2wuGLjuikcnU/qz+y1bj+ufE7fV3i6Tywyy4abp\\n1q327jQkN2HmkOjxHsM8ehShspSob1veyvOv4gsbhQKBgQCbeWgAVgEvWBC4PcL0\\nf6Hm4wTqTPgY9fSaCKoGOB1ZUd1s4Kmjsi4fj0WbqPMS23FAThL3BfdA5GcV7kav\\nDFAjdJyMI8WN7xfnQwIzW+n2GSYUj6lFRJQGAMrRgJAB3kB2n9dteThTa6RiU0wR\\ngLCzb3p4K+jF8gd8vYGhInelfQ==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"monitoring-nndz@fjord-ml-550302.iam.gserviceaccount.com\",\n  \"client_id\": \"185962547084457861468\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/monitoring-nndz%40fjord-ml-550302.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  metrics_enabled61 = false
  # defaults for local runs
  retry_limit63 = 3
  metrics_enabled64 = false
  metrics_enabled65 = false

  user_password = "lE1irsyNy!U?ZYSa+$AgN"
  # defaults for local runs
  timeout_ms67 = 5000
  metrics_enabled68 = false
}