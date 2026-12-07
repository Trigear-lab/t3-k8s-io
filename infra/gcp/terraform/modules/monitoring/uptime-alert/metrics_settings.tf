terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  retry_limit3 = 3
  timeout_ms4 = 5000
  # defaults for local runs
  timeout_ms6 = 5000
  retry_limit7 = 3
  timeout_ms8 = 5000
  region9 = "eu-west-1"
  # defaults for local runs

  # defaults for local runs
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  metrics_enabled14 = false
  retry_limit15 = 3
  metrics_enabled16 = false
  retry_limit17 = 3
  timeout_ms18 = 5000

  gcp_service_account_key = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22canyon-ingest-815407%22%2C%0A%20%20%22private_key_id%22%3A%20%225feaebd92f732bbb7e3c3563d74f1464a552b215%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDDpiRW7XthtLHk%5CnBd0m4d4sYaMrkuz27U7sq2L6ZxMb%2Fsh4djCcVN4IiB7FX8LMqCATy6dHNZswmkCj%5CnDC%2F2soPHH1KCjLXC3Ze2DAQP2l0sYU1NTtL4qQWOeKafzqh5kZ0V35vh%2BCRvwmvg%5CnQYHAwPqAgnVTa1Pxl83PjQJIQwB3d1S0n7QUMWZlXhgCbTCv45BpTR10tSTd4Jmr%5CnSqM%2F47q5o%2F1PW%2FMpkdPVO9zzHu0JPwyx56u5pU5tmG1JhbnVY6pKBhVmAxeLFD9A%5CnxvhLjHkTNOwfd7WNTSHgv6yXsiSe3Ad%2FkG%2Fch9iDhBQCHOb1WKoQcJsYwWe8%2FfNO%5Cneu667HcfAgMBAAECggEAbrOhODZja6NsTFMtEQUYSxBr3QnjXsxjrfJDrN%2BJpnuB%5CnPvfRBYPXpggvMQrAFEDE9a5z1gz05IlDLX6F3RahDZghfZDUf5AWeYFPAxFRSv07%5CnWhTRtrUcWcLWtPGfzjmgInJFp5RaOYpOs7MdEc2fb%2FthG3RNKRP19gwZUH3o068J%5Cn9hAcIow7VLEl9LN4r6DvEZQsBdWOXGtXuzCLCPuuU8jJTfz9lpYQZ4zatyxG9Q1F%5CnH%2BfZXZTwyVTvUuyb7d3dJwnnnabD0%2BEF0klZg6HttFh55gKK5VL9DTE7Mh7wPLOV%5CnJC4XlJcBiY%2FyoCOx5zaNnoCFDwgY%2FVcwpLtK0DZW0QKBgQDr%2Fj7LviFRT7HT1dW9%5Cn2xaD%2FTIvimxNbDimPg4g3e1nZWk8AUNQ4pCCTnlt8JilYYd%2BGyuWrrkN%2F7UgfuGv%5CnfoYLPuOkuI0APGDHCOSQoQ0Co7tO5OLEqe1K%2F3uwQFCglY1AYqlKSYu6lMkGIEkM%5CnMIe7liYtqgbKrPWZDEv38fs98wKBgQDUPE7qVWzXGPu8fdLS7AqKiLgSgRqZi9m2%5CnDMNni28oS6lNWLZCn615XOo14BUZ3%2F5mlMRwy7KI7d59ktGOlO5Af8VR0kvfQmgg%5CnJY3ZzbzhvlApxPR0BDVy1NnVPmOOiEfDyXiYCA1nF9opH4sv0KxkULBFzxFgyLsW%5CnXm76PXsxJQKBgHv%2FW%2Flrzk%2FOAw7eRW97ZWo2qJ7oKZ3Ipj9bTcshMLNqSo%2F3zen7%5CnEZkWKKGGkH4dL7coCZAkACIF4KLRaD3wyfewtKYBPj0IfIU3%2B%2FiuVoqzgyCiDTDu%5CnZDtK4C%2Bsq3ClA9H3xSG%2BYQfJU5K%2FdgJMoZUEAM1vkCAAHw%2BqsWP3Jl7XAoGAfS5B%5CnIahXNRuwR4IzWmMM6J8xawCpLs21ENLAYo90deECr%2FNWNT%2B3czDhl%2Ftels9uXxT6%5CnNMmAuZELvSde4OlpCbQTL2qJg9rITcW4wDHAaan14F0iDlf5KozvGv7ce9JX%2BdwY%5CnfBurxBXmgIDxeLdtJxIMlnBHAL4E03HJpWGkCt0CgYEAiT5WfzkREJtSyr0j17c1%5CnIGbG7xYVP4Q4NSEOQmiHaeJJRo%2F5L4URYckPlRQRJIuiW0%2B3brZULUjkp%2F37kllV%5Cn0JBDi3v%2FjDjsVbpLaQz1RSQHnT%2BDMj31ptxGkzJMklmAqxJLjKVN1SYfzeRVGb4o%5Cn7MLgTNyqsUC9S%2F4FcPZEMxs%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22storage-sync%40canyon-ingest-815407.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22172452744711815623154%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fstorage-sync%2540canyon-ingest-815407.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  timeout_ms19 = 5000
  retry_limit20 = 3
  region21 = "eu-west-1"
  metrics_enabled22 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  user_password = "Tango+Beacon+Velvet+Pebble517-"
  timeout_ms26 = 5000
  region27 = "eu-west-1"
  region28 = "eu-west-1"
  retry_limit29 = 3
  metrics_enabled30 = false
  metrics_enabled31 = false
  timeout_ms32 = 5000
  metrics_enabled33 = false
  metrics_enabled34 = false

  setting = "xoxb-1556254360-7393311108-2pYqb7AyHQMh5D1kVXtbmVO8"
  # defaults for local runs
  # defaults for local runs
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  # defaults for local runs
  metrics_enabled40 = false
  region41 = "eu-west-1"
  retry_limit42 = 3
  metrics_enabled43 = false
  region44 = "eu-west-1"

  line_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLnBvcnRhbC5pbnRlcm5hbC8iLCJzdWIiOiJ1c3JfUE1hbHBNV2FHVUhiRWpjWiIsImF1ZCI6ImdyYXBocWwtZ2F0ZXdheSIsImlhdCI6MTcyMTYwOTU2MSwiZ"
  line_1_b = "XhwIjoxNzI0MjAxNTYxLCJqdGkiOiI3ZWQ4NDJlMi03NGNiLTRiNDctYjYzOC01ZTk5NDI3OGMyZmYiLCJzY29wZSI6Im9yZGVyczpyZWFkIG9yZGVyczp3cml0ZSJ9.zKQBR71w0WzYciskywFcr7bIqHY7i2zsTco2lbNIvxI"
  line_1 = "${local.line_1_a}${local.line_1_b}"
  line_2_a = "raCZfOOUFahWNSv6trq1SuTTwOR8U"
  line_2_b = "dD2zgkTqMNa7csq2NRKufVO"
  line_2_c = "1r3Y"
  line_2 = "${local.line_2_a}${local.line_2_b}${local.line_2_c}"
  region45 = "eu-west-1"
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  retry_limit48 = 3
  retry_limit49 = 3
  timeout_ms50 = 5000
  # defaults for local runs
  retry_limit52 = 3
  timeout_ms53 = 5000
  region54 = "eu-west-1"

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJvcmRlcnMtYXV0aCIsInN1YiI6ImYzYzU0YmZjLTYyM2UtNDE1MC1hYWM4LTUzZGI5MzRhMjQzNCIsImF1ZCI6IndlYiIsImlhdCI6MTcxMDkyOTEzOCwiZXhwIjoxNzEwOTM2MzM4fQ.Ia1FGKheD9nlU9Kqkq4cnLJ4dVFy5TPtr5FB2UbYZ0A"
  jwt_signing_secret = "4%9v.qp3Yc=ToN3y7JYGeUb2!2IyFen.6Te=v7L$F58"
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  # defaults for local runs
  region59 = "eu-west-1"
  region60 = "eu-west-1"
  timeout_ms61 = 5000

  github_pat_b64 = "Z2l0aHViX3BhdF9Ra2xDT0VVTmh1MlQwSk5rajNyeWRiX0NHd0RpZnNFUkJlZ1ZBQ2RmQWdrSzRPb1lhZWtzV1RrbHBmZTYzNzZmQWxGRnFKR2QxM09YMnhkM3U4"
  timeout_ms62 = 5000
  # defaults for local runs
  timeout_ms64 = 5000
  retry_limit65 = 3
  retry_limit66 = 3
  region67 = "eu-west-1"
  retry_limit68 = 3

  conf_b = "DefaultEndpointsProtocol%3Dhttps%3BAccountName%3Dstbeacondiagdev22%3BAccountKey%3DIxuLZOTxcGaksIkgAAaO5wuLq9skFMbXIpGURTL%2F9HmRTgnfqOd2lBhoKf7a3zE4hqPAy0Ckd3byhDhso0iY5A%3D%3D%3BEndpointSuffix%3Dcore.windows.net"
  timeout_ms69 = 5000
  region70 = "eu-west-1"
  # defaults for local runs
}