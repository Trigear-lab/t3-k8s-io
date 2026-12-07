terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  timeout_ms2 = 5000
  metrics_enabled3 = false
  # defaults for local runs
  # defaults for local runs
  region6 = "eu-west-1"
  metrics_enabled7 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit10 = 3

  jawsdb_url_a = "mysql://migrator:eVz%23%3A6%3AK1E%5D6%7DK9MoIEJ%3B%2B@cms-staging-mysql.zgn5cy9j0m85.ca-central-1.rds.amazonaws.com:"
  jawsdb_url_b = "3306/app_production?ssl-mode=REQUIRED"
  jawsdb_url = "${local.jawsdb_url_a}${local.jawsdb_url_b}"
  retry_limit11 = 3
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  region14 = "eu-west-1"
  # defaults for local runs
  metrics_enabled16 = false
  # defaults for local runs
  # defaults for local runs
  region19 = "eu-west-1"
  retry_limit20 = 3

  api_key = "CDSIyLaK5TOGxwc7kajq5Cs6vQAvdib34ZgHh"
  metrics_enabled21 = false
  region22 = "eu-west-1"
  region23 = "eu-west-1"
  # defaults for local runs
  timeout_ms25 = 5000
  timeout_ms26 = 5000
  metrics_enabled27 = false
  # defaults for local runs

  blob_1 = "AKIAU2X227IAIQX47LHC"
  blob_2 = "HzuuE+bIxbbUrrs905Sg9YmFzgy6DWIsRynLFfM0"
  metrics_enabled29 = false
  timeout_ms30 = 5000
  retry_limit31 = 3
  region32 = "eu-west-1"
  metrics_enabled33 = false
  metrics_enabled34 = false
  # defaults for local runs
  # defaults for local runs

  region37 = "eu-west-1"
  region38 = "eu-west-1"
  timeout_ms39 = 5000
  region40 = "eu-west-1"
  metrics_enabled41 = false
  region42 = "eu-west-1"
  retry_limit43 = 3
  metrics_enabled44 = false

  region45 = "eu-west-1"
  timeout_ms46 = 5000
  region47 = "eu-west-1"
  metrics_enabled48 = false
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  metrics_enabled51 = false

  connection_strings_default_connection_b64 = "U2VydmVyPXRjcDpsZWRnZXItcHJvZC1zcWwtc2M1eWg1ci5kYXRhYmFzZS53aW5kb3dzLm5ldCwxNDMzO0luaXRpYWwgQ2F0YWxvZz1PcmRlcnM7UGVyc2lzdCBTZWN1cml0eSBJbmZvPUZhbHNlO1VzZXIgSUQ9YXBpX3VzZXI7UGFzc3dvcmQ9dzFIYVM+eUhbYldrPjtNdWx0aXBsZUFjdGl2ZVJlc3VsdFNldHM9RmFsc2U7RW5jcnlwdD1UcnVlO1RydXN0U2VydmVyQ2VydGlmaWNhdGU9RmFsc2U7Q29ubmVjdGlvbiBUaW1lb3V0PTMwOw=="
  metrics_enabled52 = false
  region53 = "eu-west-1"
  region54 = "eu-west-1"
  metrics_enabled55 = false
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  # defaults for local runs
  metrics_enabled59 = false

  # defaults for local runs
  # defaults for local runs
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  timeout_ms64 = 5000
  retry_limit65 = 3
  timeout_ms66 = 5000

  ssh_private_key = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACA6B01p1LW7m8J%2BCu1XZ6M0KAtJAQerfwC5LvLDTqAGCwAAAJjw%2FtbT8P7W%0A0wAAAAtzc2gtZWQyNTUxOQAAACA6B01p1LW7m8J%2BCu1XZ6M0KAtJAQerfwC5LvLDTqAGCw%0AAAAEAIdgQK4Gz1SmKR%2FE2vNYIRt6gtZxuTD40vTTPl9rqjaDoHTWnUtbubwn4K7VdnozQo%0AC0kBB6t%2FALku8sNOoAYLAAAAFWNoZW5AaXAtMTAtOTgtMTY0LTEyMw%3D%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
  retry_limit67 = 3
  retry_limit68 = 3
  metrics_enabled69 = false
}