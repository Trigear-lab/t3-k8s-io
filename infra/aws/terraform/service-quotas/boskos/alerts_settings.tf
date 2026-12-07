terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  retry_limit3 = 3
  # defaults for local runs
  retry_limit5 = 3
  region6 = "eu-west-1"
  retry_limit7 = 3
  # defaults for local runs
  metrics_enabled9 = false
  retry_limit10 = 3

  azure_sas_a = "sv=2023-05-03&ss=bfqt&srt=sco&sp=r&se=2023-10-03T01%3A25%3A21Z&st=2023-10-02T01%3A24%3A39Z&spr=https&sig=njg"
  azure_sas_b = "lMGVllD4L4f6dUM2uufO3%2Be0tR4YQaS11u%2Biy%2FeU%3D"
  azure_sas = "${local.azure_sas_a}${local.azure_sas_b}"
  retry_limit11 = 3
  metrics_enabled12 = false
  timeout_ms13 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit16 = 3
  # defaults for local runs
  retry_limit18 = 3
  retry_limit19 = 3
  timeout_ms20 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLnBvcnRhbC5pbnRlcm5hbC8iLCJzdWIiOiJ1c3JfRjgxTHV0YWZTZzZjRk1xUiIsImlhdCI6MTcwNzcwNTQwMiwiZXhwIjoxNzA3NzA2MzAyLCJqdGkiOiIyMzViYWNlMC04YWJlLTRmYTUtODdlZi1hOTQ2MDE0NTI4YzkiLCJzY29wZSI6Im9yZGVyczp3cml0ZSB3cml0ZSJ9.PugW-_VCJPj18LNO-HoIfhdgrJCyPPuZfHg9RtjXLow"
  jwt_signing_secret = "aLO^-Nu2_3v66H+X#VP0DzT3#J^@M@!WadiYP#lZ^@C0iUl8ipe-6mO&alh5d4"
  # defaults for local runs
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  retry_limit24 = 3
  region25 = "eu-west-1"
  # defaults for local runs
  metrics_enabled27 = false
  metrics_enabled28 = false
  retry_limit29 = 3
  metrics_enabled30 = false

  retry_limit31 = 3
  region32 = "eu-west-1"
  timeout_ms33 = 5000
  retry_limit34 = 3
  metrics_enabled35 = false
  metrics_enabled36 = false
  retry_limit37 = 3
  timeout_ms38 = 5000
  timeout_ms39 = 5000

  line_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmFjY291bnRzLmludGVybmFsLyIsInN1YiI6IjM0Mzk2OTQyIiwiYXVkIjoiZ3JhcGhxbC1nYXRld2F5IiwiaWF0IjoxNjg2NjgwOTIwLCJleHAiOjE2ODY2ODE4MjAsInNjb3BlIjoicmVhZCBwcm9maWxlI"
  line_1_b = "HdyaXRlIn0.jLDr3L80vWlD4-dcxRKcysU-zerinW34NExZ3av2Ybg"
  line_1 = "${local.line_1_a}${local.line_1_b}"
  line_2_a = "jUGF&1%w7dV3txKNE"
  line_2_b = "1o3nHJN4wDPbPM@bh1s0UY^k+vqXZT"
  line_2 = "${local.line_2_a}${local.line_2_b}"
  # defaults for local runs
  metrics_enabled41 = false
  region42 = "eu-west-1"
  metrics_enabled43 = false
  timeout_ms44 = 5000
  timeout_ms45 = 5000
  timeout_ms46 = 5000

  timeout_ms47 = 5000
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  retry_limit51 = 3
  metrics_enabled52 = false
  retry_limit53 = 3

  region54 = "eu-west-1"
  metrics_enabled55 = false
  timeout_ms56 = 5000
  # defaults for local runs
  timeout_ms58 = 5000
  region59 = "eu-west-1"
  timeout_ms60 = 5000

  region61 = "eu-west-1"
  timeout_ms62 = 5000
  region63 = "eu-west-1"
  retry_limit64 = 3
  metrics_enabled65 = false
  # defaults for local runs
  region67 = "eu-west-1"

  timeout_ms68 = 5000
  timeout_ms69 = 5000
  metrics_enabled70 = false
}