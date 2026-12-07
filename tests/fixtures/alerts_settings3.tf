terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  # defaults for local runs
  timeout_ms4 = 5000
  retry_limit5 = 3
  timeout_ms6 = 5000
  # defaults for local runs
  region8 = "eu-west-1"
  metrics_enabled9 = false

  github_token = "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"
  # defaults for local runs
  # defaults for local runs
  timeout_ms12 = 5000
  timeout_ms13 = 5000
  timeout_ms14 = 5000
  retry_limit15 = 3
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  region18 = "eu-west-1"
  # defaults for local runs

  content_a = "redis://celery:VZWvfhBYnmIIB6dd78ikW@"
  content_b = "redis-pu"
  content_c = "bsub-08.prod.data.internal:6379/2"
  content = "${local.content_a}${local.content_b}${local.content_c}"
  region20 = "eu-west-1"
  # defaults for local runs
  region22 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region25 = "eu-west-1"
  # defaults for local runs
  region27 = "eu-west-1"
  # defaults for local runs

  slack_bot_token = "xoxb-5179641139-168089411355-Y5ZIwiAKpj5aTnmtFjy3dMR0"
  region29 = "eu-west-1"
  retry_limit30 = 3
  # defaults for local runs
  timeout_ms32 = 5000
  retry_limit33 = 3
  retry_limit34 = 3
  metrics_enabled35 = false
  metrics_enabled36 = false
  retry_limit37 = 3
  metrics_enabled38 = false

  database_url_b64 = "cG9zdGdyZXNxbDovL3N2Y19pbnZlbnRvcnk6U2FFOHcyeXVFbWpCT0ZteFVAcGctY2F0YWxvZy0wNi5wcm9kLnBsYXRmb3JtLmludGVybmFsOjU0MzIvbGVkZ2VyP3NzbG1vZGU9dmVyaWZ5LWZ1bGw="
  metrics_enabled39 = false
  region40 = "eu-west-1"
  metrics_enabled41 = false
  metrics_enabled42 = false
  retry_limit43 = 3
  timeout_ms44 = 5000
  metrics_enabled45 = false

  google_api_key_b64 = "QUl6YUtFQUhobm1YN3pyRWxvLW5qbWRDVXhXSEw3cjNUcUo2VG02"
  timeout_ms46 = 5000
  # defaults for local runs
  # defaults for local runs
  region49 = "eu-west-1"
  # defaults for local runs
  metrics_enabled51 = false
  timeout_ms52 = 5000
  # defaults for local runs
  # defaults for local runs

  payload = "mysql://api_user:HVU6gIQjUEsgjo5BuD6ktxM65O@mysql-customers-10.qa.platform.internal:3306/payments"
  timeout_ms55 = 5000
  retry_limit56 = 3
  region57 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled62 = false
  region63 = "eu-west-1"
  # defaults for local runs

  buf_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46cG9ydGFsOmlkZW50aXR5Iiwic3ViIjoiMzg0MTc5OCIsImF1ZCI6ImdyYXBocWwtZ2F0ZXdheSIsImlhdCI6MTcwNjkyNjQ4NywiZXhwIjoxNzA2OTU1Mjg3fQ.UlFEVGp5nmripHFgPa3ppaJcJGFv7b_AscxZyDLqwwI"
  buf_2 = "lilPd2e5EwHfCdZtC3YJSAbdInXh3cSJdDym2saTV2k0ozl0MU71LNrv5qS7Bk"
  metrics_enabled65 = false
  region66 = "eu-west-1"
  retry_limit67 = 3
  retry_limit68 = 3
  region69 = "eu-west-1"
  region70 = "eu-west-1"
  region71 = "eu-west-1"

  east_ref_a = "sv=2024-02-04&ss=b&srt=sco&sp=rwdlacup&se=2025-01-12T05:27:10Z&st=2024-10-1"
  east_ref_b = "4T05:26:45Z&spr=https&sig=00BgTV%2Bwb93%2FbqInJvTMguckigyjOevunkig"
  east_ref_c = "7c7kbgY%3D"
  east_ref = "${local.east_ref_a}${local.east_ref_b}${local.east_ref_c}"
  retry_limit72 = 3
  metrics_enabled73 = false
  region74 = "eu-west-1"
}