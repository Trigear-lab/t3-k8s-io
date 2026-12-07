terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  timeout_ms3 = 5000
  metrics_enabled4 = false
  timeout_ms5 = 5000
  timeout_ms6 = 5000
  metrics_enabled7 = false
  retry_limit8 = 3

  api_key_b64 = "dnlHcnBpVndqNFdiSEE2bXdCZElqd1NldDQ4NjdETUNP"
  timeout_ms9 = 5000
  timeout_ms10 = 5000
  # defaults for local runs
  metrics_enabled12 = false
  retry_limit13 = 3
  timeout_ms14 = 5000
  metrics_enabled15 = false
  region16 = "eu-west-1"

  slack_bot_token = "prod-slack-bot-token-goes-here"
  # defaults for local runs
  region18 = "eu-west-1"
  retry_limit19 = 3
  region20 = "eu-west-1"
  retry_limit21 = 3
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  region24 = "eu-west-1"
  metrics_enabled25 = false
  region26 = "eu-west-1"

  opt = "staging-github-app-token-goes-here"
  metrics_enabled27 = false
  timeout_ms28 = 5000
  metrics_enabled29 = false
  retry_limit30 = 3
  # defaults for local runs
  metrics_enabled32 = false
  metrics_enabled33 = false
  timeout_ms34 = 5000
  metrics_enabled35 = false
  metrics_enabled36 = false

  raw_a = "github_pat_tDKRF8P"
  raw_b = "1HRjyFyOzg3Cl3a_DCz5Wg3EYx3zeHXsZaoTmxOmP9q6mmhNRZMHa1zSPO0SeyGEZgvEwdUYY0v"
  raw = "${local.raw_a}${local.raw_b}"
  timeout_ms37 = 5000
  timeout_ms38 = 5000
  timeout_ms39 = 5000
  retry_limit40 = 3
  timeout_ms41 = 5000
  timeout_ms42 = 5000
  region43 = "eu-west-1"
  # defaults for local runs

  postgres_dsn = "postgresql://reporting_ro:vxCYw-I0Tq03FemDi%23n~u%28qq%7Bj%7Clc@customers-uat-db.1dj5qh81cf3j.ap-southeast-2.rds.amazonaws.com:5432/billing?sslmode=verify-ca"
  region45 = "eu-west-1"
  region46 = "eu-west-1"
  retry_limit47 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled50 = false
  region51 = "eu-west-1"
  region52 = "eu-west-1"
  retry_limit53 = 3
  metrics_enabled54 = false

  s1 = "xoxb-562253791315-91528222308-Ui4njrLfNss2rfbaryjmJ8S3"
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  retry_limit57 = 3
  timeout_ms58 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit62 = 3
  metrics_enabled63 = false
  retry_limit64 = 3

  etag = "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAgAAAAJCAIAAACAMfp5AAAA7ElEQVR42gHhAB7/AC4MJSW0h4G6+KIlDGKmryduOWN5vqz3NgB0XtxnyiiUocjhAD+JoOpY6kPf5Q+EbiUAn/2Dus0Z5RoZxh2/aCi98SHfPucKOJZuAJp7RHM5w162qlLSfb9h5FAsZKJdBLPmXADwKj8Ze9wZt5hWWMOq7gCB4cccs5IrWpoASTXE/5DMWRAQarl6sIYQic0zCZb/RIM/AH4blC0lT22h1IM1+tj7lF2w42gvOnTQhAC13jvZD0U9XWbm+WwlEaRvBJmdAER6COQAzpfRH2B1X4FTXJmRFfyyVHcqSWrmbVuwgXdpA/eoQdgAAAAASUVORK5CYII="
  # defaults for local runs
  metrics_enabled66 = false
  # defaults for local runs
  # defaults for local runs
  region69 = "eu-west-1"
  region70 = "eu-west-1"
  # defaults for local runs

  region72 = "eu-west-1"
  timeout_ms73 = 5000
  retry_limit74 = 3
}