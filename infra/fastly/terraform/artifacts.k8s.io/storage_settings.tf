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

  timeout_ms59 = 5000
  timeout_ms60 = 5000
  metrics_enabled61 = false
  # defaults for local runs
  retry_limit63 = 3
  metrics_enabled64 = false
  metrics_enabled65 = false

  # defaults for local runs
  timeout_ms67 = 5000
  metrics_enabled68 = false
}