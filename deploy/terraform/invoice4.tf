terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  region2 = "eu-west-1"
  # defaults for local runs
  retry_limit4 = 3
  metrics_enabled5 = false
  metrics_enabled6 = false
  region7 = "eu-west-1"

  sqlalchemy_database_uri_a = "mysql://app_ro:uC%21dqP%2B2%5BWsXaBmbj7@orders-qa-mysql.qw4qpsrzgiaq.ap-south-1.rds.amazonaws.com:3306/billing?ssl-mo"
  sqlalchemy_database_uri_b = "de=VERIFY_IDENTITY"
  sqlalchemy_database_uri = "${local.sqlalchemy_database_uri_a}${local.sqlalchemy_database_uri_b}"
  retry_limit8 = 3
  # defaults for local runs
  # defaults for local runs
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  # defaults for local runs

  retry_limit15 = 3
  timeout_ms16 = 5000
  # defaults for local runs
  region18 = "eu-west-1"
  # defaults for local runs
  metrics_enabled20 = false
  timeout_ms21 = 5000
  retry_limit22 = 3

  azure_web_jobs_storage = "DefaultEndpointsProtocol=https;AccountName=stsablefilesqa09;AccountKey=K43/hU8LPTKAfuauAvDQ0GJ1qrclpFb1t0fAsxATT3J2t7FX6RxF3pIzUFnFtYGW9p+PMaNciY3VWkdAet639g==;EndpointSuffix=core.windows.net"
  metrics_enabled23 = false
  timeout_ms24 = 5000
  metrics_enabled25 = false
  region26 = "eu-west-1"
  timeout_ms27 = 5000
  region28 = "eu-west-1"
  metrics_enabled29 = false
  metrics_enabled30 = false
  # defaults for local runs

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBsYXRmb3JtLmludGVybmFsL29hdXRoMiIsInN1YiI6InVzcl9nSElOTUEydVBpd2hOZ2p2IiwiaWF0IjoxNzU5MTE4NzcwLCJleHAiOjE3NTkxNDc1NzAsInNjb3BlIjoib3JkZXJzOndyaXRlIHJlYWQifQ.i_sSCGhGovQQb6PnRvtorzEtLYZO8p-HFVVRzYrQ8ls"
  jwt_signing_secret = "BqNzmS%26Vt~TH2~a3B3w2ZVDkO4JuExKmIiEM1n%3Dj02"
  retry_limit32 = 3
  retry_limit33 = 3
  # defaults for local runs
  retry_limit35 = 3
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  metrics_enabled38 = false
  retry_limit39 = 3

  slack_webhook_url = "https://hooks.slack.com/services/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"
  metrics_enabled40 = false
  region41 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region44 = "eu-west-1"
  retry_limit45 = 3
  retry_limit46 = 3
  timeout_ms47 = 5000

  azure_storage_sas_token_a = "sv=2021-02-12&ss=ft&srt=sco&sp=rw&se=2022-01-10T15%3A59%3A52Z&st=2022-01-09T15%3A59%3A38Z&spr=https&sig=p1uU2y"
  azure_storage_sas_token_b = "6ZhGVgU6a7yY1BEQKJoO39TszuvmihEafXniY%3D"
  azure_storage_sas_token = "${local.azure_storage_sas_token_a}${local.azure_storage_sas_token_b}"
  retry_limit48 = 3
  metrics_enabled49 = false
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  # defaults for local runs
  retry_limit53 = 3
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  retry_limit56 = 3
  region57 = "eu-west-1"

  local_jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmdhdGV3YXkuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoiMzA5OTkxMzEiLCJhdWQiOiJncmFwaHFsLWdhdGV3YXki"
  local_jwt_token_b = "LCJpYXQiOjE3NjE3NzMzNDAsImV4cCI6MTc2MTc3MzY0MH0.A6-n45Py1cJL5_HQST3UYXrQktMN17CKxzQorgczmbA"
  local_jwt_token = "${local.local_jwt_token_a}${local.local_jwt_token_b}"
  prod_jwt_signing_secret_a = "7d7pvvc@yDnid@DDXMN9TFOVx*iGcj"
  prod_jwt_signing_secret_b = "dzD!"
  prod_jwt_signing_secret = "${local.prod_jwt_signing_secret_a}${local.prod_jwt_signing_secret_b}"
  metrics_enabled58 = false
  retry_limit59 = 3
  region60 = "eu-west-1"
  timeout_ms61 = 5000
  metrics_enabled62 = false
  region63 = "eu-west-1"
  timeout_ms64 = 5000
  region65 = "eu-west-1"
  retry_limit66 = 3
  timeout_ms67 = 5000

  db_pwd_a = "falcon.spruce.co"
  db_pwd_b = "pper.pebble.593"
  db_pwd = "${local.db_pwd_a}${local.db_pwd_b}"
  # defaults for local runs
  region69 = "eu-west-1"
  # defaults for local runs
}