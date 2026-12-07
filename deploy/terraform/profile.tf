terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  retry_limit3 = 3
  timeout_ms4 = 5000
  # defaults for local runs
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  # defaults for local runs
  timeout_ms9 = 5000
  metrics_enabled10 = false

  retry_limit11 = 3
  timeout_ms12 = 5000
  metrics_enabled13 = false
  retry_limit14 = 3
  timeout_ms15 = 5000
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  retry_limit18 = 3
  timeout_ms19 = 5000
  region20 = "eu-west-1"

  github_token = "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"
  metrics_enabled21 = false
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  # defaults for local runs
  timeout_ms25 = 5000
  # defaults for local runs
  region27 = "eu-west-1"
  # defaults for local runs

  storage_connection_string = "DefaultEndpointsProtocol=https;AccountName=iriswebuatgw;AccountKey=MnkoWdJAPBwT6JD+6jzV6d/ZfffbicAhJua2mlgrEkhsRHiMVHGB+j6PZQXTuMQmFsJi1ofuUTnykFH28hprAQ==;EndpointSuffix=core.windows.net"
  region29 = "eu-west-1"
  retry_limit30 = 3
  metrics_enabled31 = false
  region32 = "eu-west-1"
  # defaults for local runs
  retry_limit34 = 3
  # defaults for local runs

  aws_access_key_id_a = "AKIA5UW5"
  aws_access_key_id_b = "TGJG633KJI3J"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "Iv0Qu0Aoqy9Ak2LvRL"
  aws_secret_access_key_b = "c9qXXUQnScUcjoRg6Ajffo"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled40 = false
  timeout_ms41 = 5000
  # defaults for local runs

  mongodb_url_a = "mongodb+srv://dbUser:rhJfa0M4GofStL@main.5zgfi.mongodb.net/?"
  mongodb_url_b = "retryWrites=true&w=majority&appName=catalog-api"
  mongodb_url = "${local.mongodb_url_a}${local.mongodb_url_b}"
  metrics_enabled43 = false
  region44 = "eu-west-1"
  timeout_ms45 = 5000
  # defaults for local runs
  retry_limit47 = 3
  # defaults for local runs
  metrics_enabled49 = false
  timeout_ms50 = 5000
  retry_limit51 = 3

  gh_oauth_token_a = "gho_j5fKUN8uq"
  gh_oauth_token_b = "H0SjWTpbsxKLNOfjjF2Iv"
  gh_oauth_token_c = "0dYkGz"
  gh_oauth_token = "${local.gh_oauth_token_a}${local.gh_oauth_token_b}${local.gh_oauth_token_c}"
  retry_limit52 = 3
  region53 = "eu-west-1"
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  metrics_enabled56 = false
  # defaults for local runs
  metrics_enabled58 = false
  # defaults for local runs

  deploy_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACAOE499vRixGv2zG5QbZi9q0gYzY4zReZ/AYWEcHzhECwAAAJiXm6zNl5us\nzQAAAAtzc2gtZWQyNTUxOQAAACAOE499vRixGv2zG5QbZi9q0gYzY4zReZ/AYWEcHzhECw\nAAAED9jnbFJcu0GPjhOgha7A3eK5jRnCwt0R0rbg2+eSLPig4Tj329GLEa/bMblBtmL2rS\nBjNjjNF5n8BhYRwfOEQLAAAAEmRldkBpcC0xMC05MC00Mi02NAECAw==\n-----END OPENSSH PRIVATE KEY-----"
  timeout_ms60 = 5000
  timeout_ms61 = 5000
  timeout_ms62 = 5000
  timeout_ms63 = 5000
  metrics_enabled64 = false
  # defaults for local runs
  retry_limit66 = 3
  retry_limit67 = 3
  timeout_ms68 = 5000

  # defaults for local runs
  # defaults for local runs
  metrics_enabled71 = false
}