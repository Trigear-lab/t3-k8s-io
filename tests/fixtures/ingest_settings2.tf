terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  region3 = "eu-west-1"
  retry_limit4 = 3
  retry_limit5 = 3
  timeout_ms6 = 5000
  timeout_ms7 = 5000

  mongo_uri_b64 = "bW9uZ29kYitzcnY6Ly9ldGxfbG9hZGVyOnZmNlRuZ2lBRmVGaVNNamVXTTlkMGw2SEpyTG9aeUBjbHVzdGVyMC5lcm1sZC5tb25nb2RiLm5ldC9zZXNzaW9ucz9yZXRyeVdyaXRlcz10cnVlJnc9bWFqb3JpdHkmYXBwTmFtZT1pZGVudGl0eS1hcGk="
  region8 = "eu-west-1"
  # defaults for local runs
  timeout_ms10 = 5000
  retry_limit11 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms14 = 5000
  metrics_enabled15 = false
  region16 = "eu-west-1"
  metrics_enabled17 = false

  x_a = "mongodb+srv://wor"
  x_b = "ker:HY4FDmzSl0qkf9gA2C246Qj@core.41j8n.mongodb.net/events?retryWrites=true&w=majority"
  x = "${local.x_a}${local.x_b}"
  retry_limit18 = 3
  retry_limit19 = 3
  region20 = "eu-west-1"
  retry_limit21 = 3
  region22 = "eu-west-1"
  timeout_ms23 = 5000
  region24 = "eu-west-1"

  result_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYmlsbGluZy5pbnRlcm5hbCIsInN1YiI6IjgwOTI3ODAiLCJhdWQiOiJpbnRlcm5hbC10b29scyIsImlhdCI6MTc2ODM0Nzg0MCwiZXhwIjoxNzY4MzQ4MTQwLCJzY29wZSI6Im9yZGVyczp3cml0ZSBvcmRlcnM6cmVhZCJ9.3rA8DiLdV1fHF8KaTiWo_qGeyeVZ03rCB2VdcBrXVqQ"
  result_2 = "sr%3DBWe4Z3_Gyir%21O_D1iefRKmXmymGg6_.P66z05mKSfZVGz91pVaj"
  # defaults for local runs
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  metrics_enabled28 = false
  retry_limit29 = 3
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  retry_limit32 = 3

  auth_token_a = "NOvFisgOJ8UoS7-VSIj"
  auth_token_b = "NgVZ9f3zFNJpUvX1zHlIOJJ8"
  auth_token = "${local.auth_token_a}${local.auth_token_b}"
  retry_limit33 = 3
  retry_limit34 = 3
  metrics_enabled35 = false
  retry_limit36 = 3
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  # defaults for local runs

  slack_webhook = "https://hooks.slack.com/services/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"
  region41 = "eu-west-1"
  metrics_enabled42 = false
  # defaults for local runs
  timeout_ms44 = 5000
  region45 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms48 = 5000
  retry_limit49 = 3
  timeout_ms50 = 5000

  timeout_ms51 = 5000
  timeout_ms52 = 5000
  region53 = "eu-west-1"
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  retry_limit56 = 3
  timeout_ms57 = 5000
  metrics_enabled58 = false
  region59 = "eu-west-1"

  private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEA2tEmkIeBeDz8Gi9AaKSwx4sBUGYcqNbTZg5mHGTsqNTHepgi\ntBFQ9o75qCQsV68JmcSnlFCfeE67qV80FPDHy9X6Q2E1sVnvJtVEoGZbwA5JD7VA\ncvIWU7S37dakdsaB5Six7WyD/D8cMZZ9mbCDtB/2MsQt7+FfFMpYU579lmzytuQD\nXxIQxgCfWQtfRfMhJr2wBRg5DtASJfCoFjN6iJqjU1qMU7r80s78msyjsQ5cL44w\nZvsT1ATxSQgoOyld4mPruzG61sXzRhQgF7aNOOvjNtSc/tYZ2wdb+jskqzwIdlM1\nZV2soeIXWTJSGvDbs4a6rMMtbAlT0qUgzPRYVwIDAQABAoIBAFtVb45mMSFZ+zSG\nwpCrJWq018CSTqYevTBdFDwH2EyEPBssw1d73tp7RTPsnWGgGxbG4dfjaxzRaD1D\nEr8m3Y50aziSq9GyI0OHQ1TcRLG+hLp8wkD4UV9xEFDDBfTZ2MApI1Nhtxmj0gXU\ntepfpimaKa54+l+lJ4XLC+EjfN+7JirwF2CCYlQNKgl+TqFuD9Ok47DR5iEZ99Bn\nhPwerl6GRG9oEgcY2kNgHODuNHahAUurYhH/UcstHHWcT6b8coJPdjB0xKfLdh77\nYWHjh2Ltrd06A9c1a0YsMnn6+jYEwb+myXo9sAT2sOUTTaXB11BEx84piSPmBTEG\nlVZU03kCgYEA+BzA+huat4ia5AeUHM0nmalypBXEoF5Z2CqP0pdfVWy96VRqr5U5\nk1v/HFS3Gaxff4Jb71wy+qlyHWyyfUflmsynWcWFwtyz9IcrTRc4f3ug//RFWOwr\n20odQ1tcoYlxiEyIwmnFtWG7wyd/M8RRtOsU8bgIIIgfUA9uERqd+gsCgYEA4cX6\njHQt2VWCbIEzNDZJmovDkh5sCojf7kmVZYs47kQ4HK8AeC1F6FzDk6MbMB0FHC00\nOMZqJD33EbaTU/rChts1j4ld8kNO7bzAmSeohQlWrASeBgY+cw1PzC3ha8ExjG2n\nNqOraQPWWl916Fbx1SX4x5vg5J3rvsMrnzWDVmUCgYB1NaA0hzXf3jjN4Ian1IMQ\npGvz+BSbbfcjl3e6FKiEwoo04BxGNkisxJkP2TVme3fh1MN5oCS1JbczD1aCuKRP\nLL8iOZ2nIHwi2HgsQvv9vXmhcNQR3gAZ6DlKyK5J4ZQwv3cb4Lv1o+X/m3kMC4JN\n5YBPcJDmTWf9ekyU5+4ZYQKBgCQhgs8naI73WD/1DTS122GYLFwd8jxdWzjPHdF6\nTkoTMMemWfThieZ9se7Wk2tHuaGgulK7rhDOudNj3H/8CVV7jz7BRP+YNfFl24yn\nBBkGPZCZzJA6P5Q59SM/1GtiJ4PJqJDd8HiF3K/pxvy/rUPnJ8EJ+RudCjUlFr4L\n2lDhAoGBAKNNhLAvfDvub/h8/HfGUWzUsbJV7Iw63VmoSgou7hBvwOWRebDQ0qx3\n+wTCVRRMC0CvwiUIGUumCce4d5fsZMms+yaaI7uMmu97XcGki6zxEgOBrUwIRZ+1\nD9mQVJSTekDl+pKtRGIyZyl307+BKGijqREN15WBH/jY/44GUOSf\n-----END RSA PRIVATE KEY-----"
  # defaults for local runs
  retry_limit61 = 3
  metrics_enabled62 = false
  timeout_ms63 = 5000
  metrics_enabled64 = false
  # defaults for local runs
  metrics_enabled66 = false
  timeout_ms67 = 5000

  azure_storage_access_key = "EG0OxSQXmRtxiMAneh35oav0uq3kJV5Sj6AaQy/3bqPRSek8J53D0yBM29jy/FuRUt+hv102WLFsvdd1RjSqVg=="
  metrics_enabled68 = false
  metrics_enabled69 = false
  retry_limit70 = 3
}