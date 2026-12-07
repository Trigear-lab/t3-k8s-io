terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  timeout_ms6 = 5000
  retry_limit7 = 3
  region8 = "eu-west-1"

  server_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEogIBAAKCAQEA2M4mwf0p+pKeMJDaO+hHGzkcSeGMPpq7Fy8O6/VCFhmOS7sS\nxXTiFkJqiJr7XBw/FdO0pURAyBbd6NYl6VBL1cHyAtU/Q72Gw1CXEzI8bz10W9cE\nMW1dO9j7lWeWkzsyO9PptDjIIyN+C2XLBbs8zArEfGrPA/XOhwCJYaifiZBo9zUP\nivrrMBl59iudX20EqEMkeJx+zCLSQTGryv2CNQ5MmEXycnU76SLznqalH+zNPxJY\nkkYLqOuqfboUWiHoU+9VgSnhn9G6D8nzGeQpqv5vu9ZUOY0sSHOWUoUNzFfyHcw0\nkSzvS3vOr2P1BEON/7s+6h2k1dBbLpHTLCcD+QIDAQABAoIBACmgUzK1z+SLWBIN\nDcmozFY+vd61jn7KqJdH8r59JYYmu/pwXadJzMrnT5sQ3qgNyFMBhdKhayq/sTWu\nQDMutpDBHx1KIk54SjKf+5G0+IOHMhscCnMPA3KlM5C5BeEY4Yk5I8r1h/+vJdk8\nXyGnlIG8o"
  server_key_b = "4Mb4slo3ZFwGfCFNrRrii+VvC1VHdf069uYvTbC5q/03OIvrmyBzhdn\ntdsL+XRHd9aLp/fpErSGmo5nS/UFD4A5jZHIVDxSRswqm/BVILCZgdjdlOt5NnJT\nKJ28tXX1KemeyFk1j8Otq0Quq1FSPfTJ6Tjqwa9+uhX0A1mXi8TKH8GSh5F1AzvP\nqHtJe/ECgYEA8GA0xev8jkmvqy4jKIKht6GXyBALg4MYXY5vZVZ2fwLkeN8nmVql\nWGexaErym/c6VMNtFp7iGJD5yXPRLLC8lra9+ROlf0sgCpjpc6hUm1Sq"
  server_key_c = "L1m4IMal\n1bkj3eBxV8MbXNpIrEqaDZGDhLo+Vt6kweYaUWF2FIFsXiNlUaVsmhUCgYEA5uW8\nzvCchUiAO0pkHToNiOdtwoTAvTBWZCdRo/cf9JATuubs29aV33HflpPaj8uOy6B3\n/o/Dcr6eybwaQnEe0r+sZeFvBrynZHuA1la9U/l2VPTU0Ujp4bwFTMiLTwJ4g3YY\nDMkbbK1Tydoq5rmsHafxhfbLy5MFTz2ccA0WL1UCgYBQGr97dbkkccno8ecliOL7\nnw5FzZMIsJdeFilpS/cRPJWG8lbv9BVF8MheSRuwfiMiPD4OW8RdC3MyfzYl/n/a\neeu1JabxVMfIwEyMDnyjhwNv5CZIRerd3mTle/ZJmOt1dgjh4bqU6vk5Mhe0O14M\nf/IlTKVdEARdGs6Y9tfKQQKBgD4m7xjhKbCy4FmVX7eCTexhJ2lp5JvIbCjPcKlr\nNv3U3oq76FwQug0IkP/uUrHMQGbNjh9GwXyclQ+Gg6cI3hwqnhRah1FP7NseZ4LK\nnHIDP3gE41hmgRZTTzXo8Z7V8myomDaw16H8UgaOpGew6QSelWPTF+53Z8F5uydq\nTmN1AoGACpjACKGf+y/2VYNVvbG+CkVgmari9B6Kx5Egrg0oT98RFiE2P8EJQXAP\npUh0wSlO3kJYqQKRFSD/eNqBysOSu7/UmsL2RPKiqWX5AGN9qJNYsxtcj65Vh9QJ\nhfH/4lLg/FxxhYHfBR8tDF/5IRSBWtsXq4GbJpT02P1W2arl31I=\n-----END RSA PRIVATE KEY-----"
  server_key = "${local.server_key_a}${local.server_key_b}${local.server_key_c}"
  retry_limit9 = 3
  metrics_enabled10 = false
  timeout_ms11 = 5000
  retry_limit12 = 3
  metrics_enabled13 = false
  # defaults for local runs
  region15 = "eu-west-1"
  metrics_enabled16 = false
  region17 = "eu-west-1"

  metrics_enabled18 = false
  retry_limit19 = 3
  metrics_enabled20 = false
  # defaults for local runs
  metrics_enabled22 = false
  region23 = "eu-west-1"
  metrics_enabled24 = false
  # defaults for local runs
  timeout_ms26 = 5000
  retry_limit27 = 3

  gh_token_b64 = "Z2hwXzloTmJLQUJMV0VGYXZ1Yjg1RzFyeExZbEJKY2VzbDFLZXlFYw=="
  retry_limit28 = 3
  # defaults for local runs
  metrics_enabled30 = false
  region31 = "eu-west-1"
  region32 = "eu-west-1"
  metrics_enabled33 = false
  metrics_enabled34 = false
  # defaults for local runs
  retry_limit36 = 3

  slack_bot_token = "xoxb-92427647318-4294378644-67x3WUfHyKl62ACXboWoTmZg"
  metrics_enabled37 = false
  timeout_ms38 = 5000
  # defaults for local runs
  timeout_ms40 = 5000
  retry_limit41 = 3
  region42 = "eu-west-1"
  region43 = "eu-west-1"

  azure_storage_account_key = "qC6I2Gg2lmgm3DNrtQXtmTB2WxlA7j6bl8YqDv/i4d3nEDENdAy/Olyuz3yfdxVHweQmfQ78JF5jCoRDW0qp9Q=="
  retry_limit44 = 3
  retry_limit45 = 3
  # defaults for local runs
  retry_limit47 = 3
  metrics_enabled48 = false
  timeout_ms49 = 5000
  timeout_ms50 = 5000

  installation_token = "ghs_BY1GySvPAX5GCKYJ1lwVGtkeQW7JOp2qHi4R"
  timeout_ms51 = 5000
  retry_limit52 = 3
  region53 = "eu-west-1"
  metrics_enabled54 = false
  timeout_ms55 = 5000
  retry_limit56 = 3
  # defaults for local runs
  metrics_enabled58 = false
  timeout_ms59 = 5000

  azure_sql_connectionstring_a = "Server=tcp:catalog-uat-sql-2geoj.database.windows.net,1433;Initial Catalog=Identity;Persist Security Info=False;User ID=webapp;Password=W2X&nt@Ots6o<sk;MultipleActiveResultSets=False;Encrypt=True;TrustServ"
  azure_sql_connectionstring_b = "erCertificate=False;Connection Timeout"
  azure_sql_connectionstring_c = "=30;"
  azure_sql_connectionstring = "${local.azure_sql_connectionstring_a}${local.azure_sql_connectionstring_b}${local.azure_sql_connectionstring_c}"
  retry_limit60 = 3
  retry_limit61 = 3
  region62 = "eu-west-1"
  region63 = "eu-west-1"
  metrics_enabled64 = false
  timeout_ms65 = 5000
  metrics_enabled66 = false
  timeout_ms67 = 5000
  # defaults for local runs

  ec_private_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIOLJFmnEpFfl4frzq7nBR7Q2/+jzl0lF0RAz+ioF+JxqoAoGCCqGSM49\nAwEHoUQDQgAEgu6I+qRtUyhx8J7/S1k7Og1rf5ONQzYEev/wnIDTnbMqVEvoKyV8\nfI7EV5mMTSzwDQLzCOJ0exthtQvIsp/Bnw==\n-"
  ec_private_key_b = "----END EC PRIVATE KEY-----"
  ec_private_key = "${local.ec_private_key_a}${local.ec_private_key_b}"
  retry_limit69 = 3
  timeout_ms70 = 5000
  timeout_ms71 = 5000
}