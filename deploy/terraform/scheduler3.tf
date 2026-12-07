terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit4 = 3
  metrics_enabled5 = false
  timeout_ms6 = 5000
  region7 = "eu-west-1"
  timeout_ms8 = 5000
  retry_limit9 = 3

  atlas_uri = "mongodb+srv://api_user:Dtm1c190cBbZxq@core.3yr69.mongodb.net/identity?retryWrites=true&w=majority&appName=content-api"
  # defaults for local runs
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  timeout_ms14 = 5000
  retry_limit15 = 3
  timeout_ms16 = 5000
  retry_limit17 = 3

  # defaults for local runs
  region19 = "eu-west-1"
  # defaults for local runs
  timeout_ms21 = 5000
  retry_limit22 = 3
  # defaults for local runs
  # defaults for local runs

  result_b64 = "c2h3eSQlek8kWjQhKnRCb2tfJVB5"
  region25 = "eu-west-1"
  region26 = "eu-west-1"
  metrics_enabled27 = false
  # defaults for local runs
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  metrics_enabled31 = false
  region32 = "eu-west-1"
  retry_limit33 = 3
  timeout_ms34 = 5000

  claude_api_key_a = "sk-ant-api03-_7Il141kgPQEwK0tTxMh2kynj3AbmUhWvMLSsX2Kv-kJCxCh24FKGv9Eg7Hdr"
  claude_api_key_b = "aybdHT2rb4WYdBMrgROxGnWTuDPqdm0IAA"
  claude_api_key = "${local.claude_api_key_a}${local.claude_api_key_b}"
  region35 = "eu-west-1"
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  metrics_enabled38 = false
  # defaults for local runs
  timeout_ms40 = 5000
  timeout_ms41 = 5000
  # defaults for local runs

  ci_aws_access_key_id_a = "AKIARHW77L7PN"
  ci_aws_access_key_id_b = "KEIDSVG"
  ci_aws_access_key_id = "${local.ci_aws_access_key_id_a}${local.ci_aws_access_key_id_b}"
  default_aws_secret_access_key_a = "bWfbQzVuhcUkGqrz/DQEbX4Vt"
  default_aws_secret_access_key_b = "JNtk9cuf"
  default_aws_secret_access_key_c = "UjdMRcC"
  default_aws_secret_access_key = "${local.default_aws_secret_access_key_a}${local.default_aws_secret_access_key_b}${local.default_aws_secret_access_key_c}"
  retry_limit43 = 3
  timeout_ms44 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled47 = false
  region48 = "eu-west-1"
  region49 = "eu-west-1"
  retry_limit50 = 3

  tls_key = "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDfyX+7GqMa8JfH\nWAGn8XcJprZ5wCXaf126jv1grty7ah9q4SkdO5ZytP3f3PAN4wMSmKs9owNnCgL5\nqvwAsT9yZUksx9B4aYayoQO9ErI/n4Au5462A6WIxH/w8K1G/93TqZ/cnXcfBZHx\nHfDd/KUi7CiW1BIcTUbvdZpS5D/wrp2wRzyZSJun/bmQvBUV3TXpxT5/miNjJuLi\nXBYv8h5XQcKS/gok+R3RMRdTq3sBfnY540OsSnoj08YybTp0n/Cit8Osw0UuYCFf\nnZqfdXoHbeRiMgfzN9rK3vpxF3Nz5x0inWUQoSvv/jbpm99XGszWu6wr1pdHA1zw\nYdiCLF93AgMBAAECggEACEYT4eAHPby9b9JSJVppE0NFpdSz0ZM57ObSeVudr5Qp\n2zK96WXFlzIX3Mn3WhwVhf98/Udknc+h8oce0Au9k8Yo4W31yC3mm/4V/EyPqIiG\nHbXT8ejKmvbg4BCV53UYR3YTAf4UZGI5VhfMSvjHRjZC/eiTTtaQk9PeQ8hKkORi\nHofPae36k77/0a219gnnCBNHwNWoWzLX8++g3lh7lWvDgHFh51X3zaA/yHogVyfq\ncbTIFVtiI4jl/m8N7fX8qthE+B/aHBKFvlxFir0xNcP+wNVH6HJQV82yuahcybzc\nu2q4jq5CK37R4uy0j7aSXoNvhi/W/uTJax+HmOk5cQKBgQDzqOysXSDVkKIo3kpo\nFpsh5dAZ7Ngs4oLGW1/p1MLgfEoCTgdcagqcEDXj3rXRYlbYbzcA4awD5o6FJpBH\nMEb2wFq1P6wCiuvAVQSfYzvpddxSP1o8PH6Ig4gfLUzQwnsd4KLzyDFgR/UvzUea\ndA19P2H5cPzUHely9g8JjEXiOQKBgQDrHuwOGLhBUCOCQaez/yq4oIEMDKOeuBaf\n4PDjkC+Q6OCe92z5g5Ub1ynAUqGv01IhsCE+BbxqTx9EtYneInD/toYR3wFCb2fu\na0T/JLErrGITyrlJ/9AqOS1iW98V2HH4QUvnkrskiZuiqRqH09LgHflxebquROlH\ns9uN78qPLwKBgQCKpsyOxKvDe3sbQGsc0ghTAMArkH/vArIiB6sLl3uRXIiMyTQd\nHWaOKhdQZNIXpRsALEEjakeFLLRbBnfBWrJ3BTxYuTO7eqvulTJ9NG3KSrwlvVEu\nx8nFCvvxqch1XsXKWaLAkGGwhSH7opelR3bJl8C7vdTRK3hFZ8lkyIKX2QKBgQCF\nXoH6MQ17hvDNd16gnJJoLitlYVoCs1uqDxe1jdldcqvPoHxBQOF47GDzhivPJ6jE\nETuaCfjpuL385Jky1wiQFMISKxR00er7c/+sVuzk4CC2J11ZW3GCMfLLg1+U7bUg\nZDGhRzs+q4wMBa5V89L/bCFNvAYnylElaiGVbrrQ4wKBgQCf66NTqIBjeN0Jndb8\nYFJL8WNncUXnbo/yFQM3r9sVGS0qAqD+P3L9FDXSejHnPnGjqed56s7IASfmRisl\n0FOIAhfKmB2GBQCIZ9dpFrVBOnR9OgHnnrLfRlxnDXx97K8P0A5ZKMriOxzvZT57\nU1ICzRhT0T7Yiqlm+jYo56JRSQ==\n-----END PRIVATE KEY-----"
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  metrics_enabled53 = false
  metrics_enabled54 = false
  timeout_ms55 = 5000
  retry_limit56 = 3
  timeout_ms57 = 5000
  timeout_ms58 = 5000
  # defaults for local runs

  backup_aws_access_key_id = "AKIAFLATPBG5L4T673QW"
  eu_aws_secret_access_key = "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"
  # defaults for local runs
  # defaults for local runs
  region62 = "eu-west-1"
  # defaults for local runs
  timeout_ms64 = 5000
  timeout_ms65 = 5000
  # defaults for local runs
  region67 = "eu-west-1"
  timeout_ms68 = 5000
  # defaults for local runs

  app_secret = "97186D97732B2620A9C7DA75EB0C95CC6E6D668F"
  region70 = "eu-west-1"
  retry_limit71 = 3
  retry_limit72 = 3
}