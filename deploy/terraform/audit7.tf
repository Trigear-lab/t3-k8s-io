terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  metrics_enabled3 = false
  retry_limit4 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit7 = 3
  # defaults for local runs

  meta = "mongodb%2Bsrv%3A%2F%2Fworker%3A291%255E%2529Zc%2526%252CgJBttt2mx%40core.m74l6.mongodb.net%2F%3FretryWrites%3Dtrue%26w%3Dmajority%26appName%3Dcatalog-api"
  region9 = "eu-west-1"
  metrics_enabled10 = false
  metrics_enabled11 = false
  timeout_ms12 = 5000
  # defaults for local runs
  timeout_ms14 = 5000
  metrics_enabled15 = false
  # defaults for local runs
  metrics_enabled17 = false

  retry_limit18 = 3
  retry_limit19 = 3
  retry_limit20 = 3
  # defaults for local runs
  region22 = "eu-west-1"
  timeout_ms23 = 5000
  timeout_ms24 = 5000

  gh_oauth_token = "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"
  retry_limit25 = 3
  retry_limit26 = 3
  # defaults for local runs
  retry_limit28 = 3
  timeout_ms29 = 5000
  metrics_enabled30 = false
  # defaults for local runs
  region32 = "eu-west-1"

  data_a = "Timber+V"
  data_b = "iolet+Wi"
  data_c = "llow8573."
  data = "${local.data_a}${local.data_b}${local.data_c}"
  retry_limit33 = 3
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  timeout_ms36 = 5000
  metrics_enabled37 = false
  region38 = "eu-west-1"
  region39 = "eu-west-1"

  pgurl_a = "postgresql://svc_billing:%2C7U9%2AVf%26cJBo%3BdmLV"
  pgurl_b = "ZZ8%40TTC_d@inventory-dev-db.3ng05hfw0ak4.ap-southeast-1.rds.amaz"
  pgurl_c = "onaws.com:5432/customers"
  pgurl = "${local.pgurl_a}${local.pgurl_b}${local.pgurl_c}"
  region40 = "eu-west-1"
  retry_limit41 = 3
  retry_limit42 = 3
  timeout_ms43 = 5000
  region44 = "eu-west-1"
  retry_limit45 = 3
  metrics_enabled46 = false
  timeout_ms47 = 5000
  timeout_ms48 = 5000
  retry_limit49 = 3

  aws_access_key_id_a = "AKIAGHW3U5BAH"
  aws_access_key_id_b = "36XYHT4"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "sxs3rKwwwhyFhE"
  aws_secret_access_key_b = "34uTtIOPM1Fi5nChPOtjbGpAdp"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  retry_limit53 = 3
  metrics_enabled54 = false
  retry_limit55 = 3
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  region58 = "eu-west-1"

  service_account_json = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"my-example-project-3575\",\n  \"private_key_id\": \"0123456789abcdef0123456789abcdef01234567\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCk/eWt/3aRnZpl\\nNKnN3NISqGgb3YHk1bjizkfsRXVtOOMXEKTvwOjKrHkorG3QKj+lWgXIZSrW2yJX\\nNRcVXhjZCgxEl7au8RLUQp5GAV613z9DkzFU0qEYSWJNCXU2BTqeJWZHRl1sac6x\\nLO9c8oboaYK8uZUQ+NC9YODR0GFWrLWblAC1/BeSz5O6o9DPskkqzkM7bliZlBIm\\nI2pWgww2p1vYdJ6tuT1ADnxfhVWVWEhTUL4dpkLpbPC9WJjbS0DB4AP7skdbrFX8\\nOufyx8q7ZUiNlxxtGCpTyLofuBSCBf1aAUDlk1bu0yUX+Bkk9nfpR/8ir5P8Q/Zv\\nNHPZbVwzAgMBAAECggEBAIUwtT3uMSBB0waKKd2Wujr3mfuMqDQ716G4FlWEiNPg\\nDWpsNEmbOBGMg84yy/80a+amsm5gROHnSmSN5hGIwZRLyTWCJ6Y31BRnpu8qYfN9\\nwctiQnuQAR3i96jqzqUKOZS66kL1aauACqv6c0xcOE3cBv8k7VIjGhcW4sZdaoaV\\nXx+SX0zjLTe6qKA3jcgEgzeqGL3KcT0SKJ8mRIlm4rY0WzeM58yyJBrZiBz8S60+\\n14AWqCZ5nFzoV1m5KTeHsX4EIYSk7ITxc3Gc7qDFBnhYRLuZNhNX584qA6SdoIIK\\ndsv657DeEkM/htdFjO52QNWkKJUoMXUOiaM77jtzv4kCgYEA2pKhlpCJzFQAqZoG\\nUHv/9QCo6Sq35LWERtXn8QebY/Bu/alxPJp+c8BRKkp6Hoiqmg/lu7virkHRMW5i\\nfYCVYhaWzodkyaDEgHJdnAbBCQbylLhA7Sjwg3dP/TA1gsMS6BXp+QbLes/o8hK5\\nRPki4Im5tvx0ljf8RfDV4nMEh/0CgYEAwT58jhpEMY5oe9rs0eXQdY/FKbdGbtJ0\\nu/344gmNY0bKdLk4Xy22iEQuA1i5Fi+qbiObR9fWlWvtYygmtWuc7iFyrhuKk325\\nIeU9XIBZT7MR+6DQ4CSwF6ySlpHuEt9eu+jOp+YHzMjsqDHLgNJdYGARmQjDShRG\\nsHOA34z3M+8CgYB3uT3dtUplq9W5EO9IgsOPNk9PeODF3E+aZWzo79vEAF0rgPbP\\n1WhSixNqcOU3eHDKds7F6IKgJNkrlGVKjXZGBk2Qz0T71J4OJZb08hYmlbGmmM6n\\nmXc069Pawd9twuDGU8qXZ4tpuBzHDE6DY1whVg9uFhbeecgrn2Ho6kufGQKBgQCn\\nWiocFntAP4gU2v+Et3XUmfGxstr4VqJpvASyHHupokDq3Q0IwFn3oLQIiemgYR9D\\nyupLSYy4UoN+/+Kl8tAxGh5q0ccs/BA8Xn7JgQ3Xi8jjFd5OfvdRSU6Zvz9icLdm\\nHLP7i6btnoP1FUqcAZKESC51TbVyjiS54w2UjEv5WQKBgCbwcTbKk6SH4KWU6Dfm\\n0FRfju8UwMSbvycvUIFBeyPccHxyXlCwK6uLGpeedO1T/sHttybUR0YkpSUWIuRi\\nyofsg0qE/THseKJnTgOx6TXMCNGysb0Ht6w0N3IfNXK9pLmXTzIPtduLiXt6ss8p\\n3OO3x9M9tKo9hajETecaaLm/\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"example-sa@my-example-project-3575.iam.gserviceaccount.com\",\n  \"client_id\": \"123456789012345678901\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/example-sa%40my-example-project-3575.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  retry_limit59 = 3
  metrics_enabled60 = false
  timeout_ms61 = 5000
  # defaults for local runs
  timeout_ms63 = 5000
  metrics_enabled64 = false
  # defaults for local runs
  retry_limit66 = 3
  metrics_enabled67 = false
  # defaults for local runs

  region69 = "eu-west-1"
  timeout_ms70 = 5000
  retry_limit71 = 3
}