terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  timeout_ms3 = 5000
  # defaults for local runs
  retry_limit5 = 3
  retry_limit6 = 3
  region7 = "eu-west-1"
  metrics_enabled8 = false
  retry_limit9 = 3

  data = "xoxp-5816654727-6617735009377-9587991218-935c757f8bcd9afbbbff359ce9d5e5bb"
  retry_limit10 = 3
  metrics_enabled11 = false
  metrics_enabled12 = false
  # defaults for local runs
  metrics_enabled14 = false
  region15 = "eu-west-1"
  # defaults for local runs

  openai_api_key = "sk-proj-3YBZi-onvXZf9S6XyA4ZqsMcGjOQZ7JR6IGQGfquUWLHoE9GILG8U5kT_bHgYqIaUpc1uAh1EiT3BlbkFJKSwKxWJKGcpfKJE_-Pr3hMAOyVJkXxBdH7yPsZLmxYiQ7PyPBTtqKLl3LooMli"
  # defaults for local runs
  timeout_ms18 = 5000
  retry_limit19 = 3
  timeout_ms20 = 5000
  # defaults for local runs
  metrics_enabled22 = false
  retry_limit23 = 3
  retry_limit24 = 3

  db_password_a = "CanyonIn"
  db_password_b = "digo2017^"
  db_password = "${local.db_password_a}${local.db_password_b}"
  # defaults for local runs
  region26 = "eu-west-1"
  metrics_enabled27 = false
  timeout_ms28 = 5000
  # defaults for local runs
  metrics_enabled30 = false
  metrics_enabled31 = false
  # defaults for local runs
  metrics_enabled33 = false

  retry_limit34 = 3
  retry_limit35 = 3
  region36 = "eu-west-1"
  metrics_enabled37 = false
  timeout_ms38 = 5000
  retry_limit39 = 3
  metrics_enabled40 = false
  metrics_enabled41 = false

  jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKb2RIUndjem92TDJGMWRHZ3VZV05qYjNWdWRITXVhVzUwWlhKdVlXd2lMQ0p6ZFdJaU9pSTNPVGMwTVRBMU1DSXNJbWxoZENJNk1UY3pOVEkxTmpRek1Dd2laWGh3SWpveE56TTFNelF5T0RNd2ZRLkNOdUdaSC0wYk95SW16UjhPY3ZObkxCUktxMmV3RzljRTgwRFdqNnp3aDg="
  jwt_signing_secret_b64 = "QGtJWlQtcTIxJDB3dX4rMkFxN3loMFJmJkl4SF5DJF51MU5OQ1V1ekZtSmV3Lg=="
  timeout_ms42 = 5000
  metrics_enabled43 = false
  timeout_ms44 = 5000
  metrics_enabled45 = false
  # defaults for local runs
  retry_limit47 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms50 = 5000
  # defaults for local runs

  google_api_key = "AIzay4hJceWCxL9YQERWJoB0b4dn5h4_NPPPiZv"
  metrics_enabled52 = false
  # defaults for local runs
  timeout_ms54 = 5000
  region55 = "eu-west-1"
  # defaults for local runs
  region57 = "eu-west-1"
  metrics_enabled58 = false
  region59 = "eu-west-1"
  timeout_ms60 = 5000

  # defaults for local runs
  timeout_ms62 = 5000
  metrics_enabled63 = false
  metrics_enabled64 = false
  # defaults for local runs
  metrics_enabled66 = false
  metrics_enabled67 = false
  retry_limit68 = 3
  # defaults for local runs

  trace_id = "sha512-YEeHovmmCM8A9pPtMvAND6Fsc1zfQGEsS9sf9ZdvvT5Ylc1rVJPiwntmfvKLkmouA+YMM4QC4X+MpcL0fNSTiA=="
  timeout_ms70 = 5000
  retry_limit71 = 3
  timeout_ms72 = 5000
}