terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  retry_limit3 = 3
  region4 = "eu-west-1"
  retry_limit5 = 3
  retry_limit6 = 3
  retry_limit7 = 3
  timeout_ms8 = 5000
  retry_limit9 = 3

  # defaults for local runs
  # defaults for local runs
  timeout_ms12 = 5000
  metrics_enabled13 = false
  # defaults for local runs
  retry_limit15 = 3
  metrics_enabled16 = false
  # defaults for local runs

  git_ssh_key = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACB2mBxDntB16nsOpqck5bcQ0uH6t8C7oYJ9vZxCvjo1aQAAAJi5IGKPuSBi%0AjwAAAAtzc2gtZWQyNTUxOQAAACB2mBxDntB16nsOpqck5bcQ0uH6t8C7oYJ9vZxCvjo1aQ%0AAAAEDf3AsgbDf%2FCyafpIurkF0nhYuWpVPSCIX%2Bi3vU1v%2F%2FTXaYHEOe0HXqew6mpyTltxDS%0A4fq3wLuhgn29nEK%2BOjVpAAAAFGFwcEBpcC0xMC0yMTQtMTAwLTExAQ%3D%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
  # defaults for local runs
  timeout_ms19 = 5000
  metrics_enabled20 = false
  metrics_enabled21 = false
  region22 = "eu-west-1"
  metrics_enabled23 = false
  retry_limit24 = 3

  s1 = "redis://:SAMPLE_PASSWORD9999@cache.example.org:6379/0"
  region25 = "eu-west-1"
  metrics_enabled26 = false
  region27 = "eu-west-1"
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  retry_limit30 = 3
  retry_limit31 = 3
  timeout_ms32 = 5000

  # defaults for local runs
  retry_limit34 = 3
  # defaults for local runs
  # defaults for local runs
  region37 = "eu-west-1"
  # defaults for local runs
  region39 = "eu-west-1"
  metrics_enabled40 = false
  retry_limit41 = 3
  timeout_ms42 = 5000

  aws_access_key_id_a = "AKIA3OX"
  aws_access_key_id_b = "2QTU6PMFKIUZV"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "xox40BT22Qb2+qEa98ULHCjtxVuXeb7t4p"
  aws_secret_access_key_b = "VAsykY"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  timeout_ms43 = 5000
  metrics_enabled44 = false
  # defaults for local runs
  metrics_enabled46 = false
  retry_limit47 = 3
  retry_limit48 = 3
  retry_limit49 = 3
  region50 = "eu-west-1"
  # defaults for local runs

  region52 = "eu-west-1"
  retry_limit53 = 3
  retry_limit54 = 3
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  metrics_enabled58 = false
  metrics_enabled59 = false
  region60 = "eu-west-1"
  metrics_enabled61 = false

  timeout_ms62 = 5000
  timeout_ms63 = 5000
  timeout_ms64 = 5000
  region65 = "eu-west-1"
  metrics_enabled66 = false
  # defaults for local runs
  metrics_enabled68 = false
  timeout_ms69 = 5000
  timeout_ms70 = 5000

  metrics_enabled71 = false
  region72 = "eu-west-1"
  retry_limit73 = 3
}