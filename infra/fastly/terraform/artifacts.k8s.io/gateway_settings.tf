terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  metrics_enabled3 = false
  # defaults for local runs
  region5 = "eu-west-1"
  retry_limit6 = 3
  region7 = "eu-west-1"

  db_connection = "Server=tcp:myserver.example.com,1433;Initial Catalog=your_database;User ID=sa_example;Password=SAMPLE_PASSWORD4444;Encrypt=True;"
  retry_limit8 = 3
  timeout_ms9 = 5000
  # defaults for local runs
  retry_limit11 = 3
  timeout_ms12 = 5000
  region13 = "eu-west-1"
  region14 = "eu-west-1"
  metrics_enabled15 = false
  region16 = "eu-west-1"
  region17 = "eu-west-1"

  blob_sas_b64 = "c3Y9MjAyMy0wMS0wMyZzcz1iJnNydD1zY28mc3A9cndkbGFjJnNlPTIwMjQtMDMtMDVUMTclM0EzMiUzQTE3WiZzdD0yMDIzLTEyLTA2VDE3JTNBMzIlM0EwMVomc3ByPWh0dHBzJnNpZz1keFBSVDVPT3ZJMUVQY2VVZXlUUUxUMTV4TnBSdVVhcGNzOVQyaVJCQzlzJTNE"
  metrics_enabled18 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled21 = false
  # defaults for local runs
  metrics_enabled23 = false
  retry_limit24 = 3

  gh_fine_grained_token = "[LOCAL_GITHUB_PAT]"
  timeout_ms25 = 5000
  region26 = "eu-west-1"
  metrics_enabled27 = false
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  metrics_enabled30 = false
  # defaults for local runs
  timeout_ms32 = 5000

  celery_broker_url_b64 = "cmVkaXNzOi8vd29ya2VyOjlVbW9CQ1YwMWx5MjFPYkByZWRpcy1jZWxlcnktMDYudWF0LnN2Yy5pbnRlcm5hbDo2Mzc5"
  retry_limit33 = 3
  retry_limit34 = 3
  timeout_ms35 = 5000
  # defaults for local runs
  metrics_enabled37 = false
  retry_limit38 = 3
  retry_limit39 = 3
  metrics_enabled40 = false

  mail_pass_b64 = "Q29iYWx0MjAxOSs="
  metrics_enabled41 = false
  timeout_ms42 = 5000
  # defaults for local runs
  metrics_enabled44 = false
  # defaults for local runs
  metrics_enabled46 = false
  region47 = "eu-west-1"

  raw = "onyx-atlas-canyon-kestrel69-"
  timeout_ms48 = 5000
  metrics_enabled49 = false
  # defaults for local runs
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  timeout_ms53 = 5000
  retry_limit54 = 3
  timeout_ms55 = 5000

  github_pat = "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"
  metrics_enabled56 = false
  # defaults for local runs
  metrics_enabled58 = false
  timeout_ms59 = 5000
  metrics_enabled60 = false
  # defaults for local runs
  timeout_ms62 = 5000
  metrics_enabled63 = false
  # defaults for local runs

  request_id = "23d0930a1bdde113b154acf5483461295d62799b"
  timeout_ms65 = 5000
  # defaults for local runs
  metrics_enabled67 = false
}