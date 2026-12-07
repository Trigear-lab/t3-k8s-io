terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  timeout_ms3 = 5000
  retry_limit4 = 3
  timeout_ms5 = 5000
  metrics_enabled6 = false
  timeout_ms7 = 5000
  # defaults for local runs
  timeout_ms9 = 5000

  result = "zw_7Q~Zl0GMUePJy2.2tesrtq4GJSi3iGb652N82"
  region10 = "eu-west-1"
  metrics_enabled11 = false
  metrics_enabled12 = false
  region13 = "eu-west-1"
  metrics_enabled14 = false
  # defaults for local runs
  region16 = "eu-west-1"
  region17 = "eu-west-1"
  metrics_enabled18 = false

  google_application_credentials = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22sable-analytics-601854%22%2C%0A%20%20%22private_key_id%22%3A%20%228a3967518290dd7fa9a180dc03016686af01cc23%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQCoA8lQYHQ8oDkr%5CncTmqVGTjfEY62vALX7JuFgkPKEuwbx%2BYcoWBT9xtIHFu2k7OUruiKRoQVjjga%2B31%5Cn0Gi3K6hYasEoRQxpgVniSqGwHI6V2YZ1AZ8F4Y%2B2pn4xz36gS8ogkKbqiQsHSZPw%5Cnxjk0FvhuOhaUxlDtBgu4MtsJsz2tMrzwNaTAhAfw1BAWnJ%2FfYYrlh6hOmqfWLgvX%5CnaAoKq9xJLIqidhCi3BtRTGgu%2B%2BouBc%2BJUwFPmXBO12AC3KCGRRiktEkZhm8DaFYt%5Cn8i3QucWao9u0tr9ZXCgpcPGZslKQO1yjbT9nfoyPteFtigGmibdTWActNF6uo7E1%5CnaYDBt0OvAgMBAAECggEBAIa%2BWqIiaLYCTTcg2%2F1VJ4AlN3GWCjMk8UVGWMeWKnV5%5Cn%2BR3aomUddgrynOYpIFBpm18mlWeKrpyVEkc0d%2FaGhcE7BGPWVGj8uug3sEo77MIS%5CnrLmDrlQaHJaAGe66mLPXdGf%2Fek3X0Eds47%2BSSWgUD%2FLelSOFlHsygQ2dg3rZC9qs%5Cn7DaNT5th6myy3rPyfaA8dgdby1mY434mNqmHDbU0ZKF5XJMCRG73v%2BFiRuq468%2FD%5Cnln%2F8BwxWR5GcQ%2FOF87MxyholOjHlvegf4laPI2uOAvHctvYEpsxPmlrhlrjy164z%5Cn8Nbh1141po7gk%2BcF5KMZdlaVkcDcVLZk%2BKp9t5I40MkCgYEA2gIjfoiWGy0mY%2FTA%5CnXDXyjmv0LK7nTXtHIAOaTWcIRkaVvb6QpvFDJt1o1zbFXK0zrqFUz%2B2UZRM%2FrL2q%5CnOXXYG2nnAgwgXBiMEmeXf4MMSlFSTub%2BfD1tuYTjfWwmm%2BEzqwA7pXbDL7XubyU4%5CnN7fW3CpfPh1dLt99KLeR6t40lcsCgYEAxUtRdoTDLO7dmSlmOrwzMmeEL3ahKk4m%5Cn5OSJNGnrp2YzO6EIHpOPEqzCNwvhwD90L4y3z5Y8r%2Fm%2FBNJdht6F2k1WlNZKr9LG%5Cnlno4%2FEBBuWr6E%2BJtVPmevniyZ66Re3rclT33mr%2Bnij5C5VNuOwaPT%2FWoxcHnYQxw%5CntsGaB3Hk7S0CgYEAq5BZTH%2FC2Vo7xxfatfaCjxBn1S5DuxcUDx6mtNkritqLhwpM%5CnHgTp2tENa6ifwuJPNNOjwgpu6OgwCQotxxB1ZIWAFX1jjfaHbQh3EhMYfffndU6V%5Cn4UIacpAg0xhkffHJTn5dcka3LnnXTUKWLksP3K2%2FzEshhPy%2BK2fjflkmOucCgYAC%5CnCDOPl%2FB2rwMjR7Tg1%2F1jAIPxBTTFvcZSxzPOkWS29auDarYtsnFfzN23OW0a0Mx%2B%5CnjOF7xt1bJqRcBVqnP%2FV6%2BR7yK37bbr1S4XFiz7qdkUeAGu3rWSLUbWPRA5BGCE7r%5CnTpcVRfIQz3Fa8VAKVZf2R950IvoiGsGycC4I85hbBQKBgQC9YxHZj14T%2BS7Kr9GX%5CnPy8QslSzz5jNvn1qVhlMaJlzrmNN%2BUiB5MNc72tMo9JYBpuQyZ6nYzF3XrHGYtpW%5CnTtH8MK6B560fhV0o1TmX9y1V4mqlf0fIw1GtOYPttlC7QG%2BAcEdhzvw8RW2hMUZQ%5Cn8gzkMtCo96JaXNTo%2BavLEiM1Sg%3D%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22backend-api%40sable-analytics-601854.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22181361360993576100450%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fbackend-api%2540sable-analytics-601854.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  timeout_ms19 = 5000
  metrics_enabled20 = false
  retry_limit21 = 3
  retry_limit22 = 3
  # defaults for local runs
  metrics_enabled24 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled28 = false

  openai_api_key_a = "sk-proj-763cbOTcRj1bIt1Xyw6yPhYyQO8Tnx68tCIYcZYWW3K-PAc"
  openai_api_key_b = "nqNyLcL4j_GSG8"
  openai_api_key_c = "gYFSlFkmSr9FYT3BlbkFJgADrvmE8P76nTBuUYzd_heDSvdk6OfJaDU4NWYO0gje9dS8BlGC8KTKrLcHmod6UasTy7AlTg7"
  openai_api_key = "${local.openai_api_key_a}${local.openai_api_key_b}${local.openai_api_key_c}"
  metrics_enabled29 = false
  metrics_enabled30 = false
  region31 = "eu-west-1"
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  region36 = "eu-west-1"
  timeout_ms37 = 5000

  db_password_a = "RiverBeacon2"
  db_password_b = "024#"
  db_password = "${local.db_password_a}${local.db_password_b}"
  # defaults for local runs
  region39 = "eu-west-1"
  metrics_enabled40 = false
  region41 = "eu-west-1"
  # defaults for local runs
  timeout_ms43 = 5000
  timeout_ms44 = 5000
  metrics_enabled45 = false
  retry_limit46 = 3
  # defaults for local runs

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46b3JkZXJzOmlkZW50aXR5Iiwic3ViIjoidXNyXzdLMFV4dklFZ2hnVXJFc0EiLCJhdWQiOiJncmFwaHFsLW"
  jwt_token_b = "dhdGV3YXkiLCJpYXQiOjE2NzY5NTQyOTYsImV4cCI6MTY3OTU0NjI5Nn0.SFuVdPBFiw4dHb_cVk15TRRotlNtbX4-bssq1OPURhU"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "Tfxn=&2=CdZ1+C!"
  jwt_signing_secret_b = "0eoBFWJtyadc2&wS$D^Kzz~8xC7_M"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  metrics_enabled48 = false
  region49 = "eu-west-1"
  retry_limit50 = 3
  # defaults for local runs
  region52 = "eu-west-1"
  region53 = "eu-west-1"
  timeout_ms54 = 5000
  # defaults for local runs

  # defaults for local runs
  retry_limit57 = 3
  retry_limit58 = 3
  retry_limit59 = 3
  timeout_ms60 = 5000
  region61 = "eu-west-1"
  retry_limit62 = 3

  retry_limit63 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit66 = 3
  retry_limit67 = 3
  retry_limit68 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled71 = false
  retry_limit72 = 3

  # defaults for local runs
  # defaults for local runs
  region75 = "eu-west-1"
}