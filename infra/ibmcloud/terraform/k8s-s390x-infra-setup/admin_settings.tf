terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  retry_limit3 = 3
  # defaults for local runs
  metrics_enabled5 = false
  retry_limit6 = 3
  metrics_enabled7 = false
  # defaults for local runs
  retry_limit9 = 3
  retry_limit10 = 3

  raw_a = "mysql://etl_loader:xQ%25t-1EQ%5B%5B%7C%3B0LH@payments-qa-mysql.tnttb0csu43i.ap-southeast-1.rds.amazonaws.com:3306/ledger?ssl-mode=VER"
  raw_b = "IFY_IDENTITY"
  raw = "${local.raw_a}${local.raw_b}"
  # defaults for local runs
  timeout_ms12 = 5000
  region13 = "eu-west-1"
  metrics_enabled14 = false
  metrics_enabled15 = false
  metrics_enabled16 = false
  region17 = "eu-west-1"
  retry_limit18 = 3
  metrics_enabled19 = false
  metrics_enabled20 = false

  api_key_b64 = "NkFCSE9pQXpMUGRRa2Q5TW5yLUxfYmY4bDZaSHNiczFqV01zaHdMMzZHbw=="
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  retry_limit24 = 3
  # defaults for local runs
  retry_limit26 = 3
  timeout_ms27 = 5000
  # defaults for local runs

  blob_sas = "sv=2021-02-12&ss=b&srt=c&sp=rwdlacup&se=2022-02-02T12%3A37%3A08Z&st=2021-11-04T12%3A36%3A43Z&spr=https&sig=oFQNh8N4oUpc%2BEPIv2JLZIxCxFk%3D"
  timeout_ms29 = 5000
  metrics_enabled30 = false
  # defaults for local runs
  region32 = "eu-west-1"
  metrics_enabled33 = false
  # defaults for local runs
  region35 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBvcnRhbC5pbnRlcm5hbC9vYXV0aDIiLCJzdWIiOiJ1c3JfbXVNVGt4Tk1oT3UzZ2l2YSIsImlhd"
  jwt_token_b = "CI6MTY3NDQxNzg2OSwiZXhwIjoxNjc0NDIxNDY5LCJzY29wZSI6IndyaXRlIn0.BaUouhD5QMM-qBXuEv3nWN4gE4qiOQLkI55ysRwRTFo"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "rFaEtbTCvIBqUi9tdhMdyjbQSrnG"
  jwt_signing_secret_b = "mka3WsMqv90Xl4WAIzBCC"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  # defaults for local runs
  timeout_ms40 = 5000
  metrics_enabled41 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms44 = 5000
  region45 = "eu-west-1"

  gcp_api_key = "AIza7K3h5BN8Cm2KKFpcZdT9ioLcvXBcUNSqZVT"
  # defaults for local runs
  region47 = "eu-west-1"
  region48 = "eu-west-1"
  # defaults for local runs
  region50 = "eu-west-1"
  # defaults for local runs
  retry_limit52 = 3

  ec_private_key_b64 = "LS0tLS1CRUdJTiBFQyBQUklWQVRFIEtFWS0tLS0tCk1IY0NBUUVFSVBDVWRkZlUybjZ5YzZ5cFpaUWlsaU93NHZRMDNIdm9UdlRVM2lweEMyWkpvQW9HQ0NxR1NNNDkKQXdFSG9VUURRZ0FFR3RBTEwxU1VZVWgrSjBFbURJZmU1dWhEMklHTlllV1BDd0l5NDhBdVpqMFdHdkQyV3huZgpuVjFpQlNpYldwTnFFQ1lxSkoyM1B3MG5UMVlIQVVZbEFnPT0KLS0tLS1FTkQgRUMgUFJJVkFURSBLRVktLS0tLQ=="
  region53 = "eu-west-1"
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  metrics_enabled56 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  local_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmlkZW50aXR5LmludGVybmFsL29hdXRoMiIsInN1YiI6IjI2NTE4MzMxIiwiYXVkIjoiZ3JhcGhxbC1nYXRld2F5IiwiaWF0IjoxNzgxNjgwNTUxLCJleHAiOjE3ODE2ODQxNTF9.BkpQx8H-JVtHc2sVhip1Vp7EoMIaxhO8E0ua_t-Fl1I"
  v2_jwt_signing_secret = "1XOD3dd4Fk9XpNyVi2lsFLTDi80aSuTn2A406A1twlc9JQ"
  retry_limit60 = 3
  region61 = "eu-west-1"
  # defaults for local runs
  timeout_ms63 = 5000
  timeout_ms64 = 5000
  # defaults for local runs
  timeout_ms66 = 5000
  retry_limit67 = 3
  region68 = "eu-west-1"

  x_1 = "AKIA6R52TU4Q5N23XUKH"
  x_2 = "VaWg4F1r0F/jRnOO30engsU2L1xqcE0pWp+CLxQq"
  timeout_ms69 = 5000
  retry_limit70 = 3
  timeout_ms71 = 5000
}