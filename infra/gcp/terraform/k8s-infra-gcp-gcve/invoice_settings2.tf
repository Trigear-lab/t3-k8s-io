terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  metrics_enabled6 = false
  region7 = "eu-west-1"
  retry_limit8 = 3
  region9 = "eu-west-1"
  timeout_ms10 = 5000

  private_key_b64 = "LS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tCk1JSUV2Z0lCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktnd2dnU2tBZ0VBQW9JQkFRREJEdFg4VnF2N2pZSVgKNElyaDFhZEFLckxBclpTWnJ3NVJKSGVIbC9UanV3TlltbFV3K1dKSHVkT0g3eUM1NXdUSFVYdlVJU1FaNU1heQp6Z3JrZkI4MWhLRXZzQ1d0cVJKcElPU1lTVi9rWFJNbmdESVRGZXRFWFpPV1o0VXZMald1SjNuN2I0UzR2N25RCkwreWhtTUMxVlBreHhYeDFtcGVwamNsSER4VU12ZGxpVlBRQ3NOd3IzZTk0QXVSTzdwelJoOStXZmh2OGNWc08KVmNueFpVUUpMYjh2WFFEeUdzTjNkUy9ULzN2ZjFDbWNzcW1WN3ExNDFHOFpUbjc2Q1JUUGJUUEtIRE5oV3o5eQovQ2lQTGpCNm1oYTZjMWlmRktNWTc2NW9sTmZKWjAzMm8yQ002ZVB6NlEwdGJacFo4UXBQeGRDZmdWbnU4Y0RlClREK0xYWWxqQWdNQkFBRUNnZ0VCQUlIb3ZjMmpkTzg4OWNHamMxRXNOL05SeUI4bnJzc0xwUktzKzFIZXl3ZEQKSEtsT2tPejNvMDZvbU5McjhwV21BdTBzdzZxbThtZ0tManE3czFDMHhUdDZHQXpDOTFlNFlZOGtkeTZTa1ZoVgoyVUhIWGVyQjRTS0w1WGhjQ0o4SzlVeFBmQ0habFBITThmaEpoMjNtSUNibEd4cUd6WTFGamJDbW5ENll3NDFpCk5jZzd5MWo0T1FWTE94MXR5S0tMNjdYYm42Q3c1QWtYL0trSVZ2K2E2SnRpYUwyZGd5SFQzUTVSMDYvandvazEKYVNNaS9hNFR0QmNocnJ3VkQzRUpQaTFJR0pMMVR3bnhWQUxYQ0xxMlRpWnRiczJRTUpybEExK0F0c1pwWVZKTQo5RFBJOUhuWGphdkJWWFZkRWxoMlpUNHFNMkhsQk5oSE1LUzlhbVYzUCtFQ2dZRUErbTJqcE9LeGlFUGZ2R0Z2Cld5eGlkT2RFME1McU9PVUJBUWZiMWJnL05xVmN0VDE1ZmJoOUNIM3NXTWsveC9Ja1Fpcm5yK2FVYjRvM0EvSW4KTEd6WVRKQzlHRS9nL1hEeHQyTDUyZjNQdVQ1YWRkc1JzNzhHUGUybnpsR3hXSzN5WnEyTjVkV2pOcFN1MGY0SwoyZElUNjBmNzZ4bUFwQjJIWW43RlNaTnk1ZlVDZ1lFQXhWcHU3UGhGUVRTU0o1MGJoZUhhZktoWUovNjlsZjFpCnplTVBaYjcwUkhwQXMvQWlWMm12OFBqQVpNb3pXT3lBMHRoZ3ZVS3MwcDNBczdwd1lBMnBuNWhsaVl1b2xwdXUKTkd4Y1BZT20wR3MvaDBSTkd1SmtYWks1bzlERGRGdTNYaDcweUwzd3BtN29IazZhRmovNGNQSjUyVEZ1OFZMQQpIVldmb0J1R3d2Y0NnWUVBem5zZjlvL0RlV3NkU3FHN3d4enhnUm8rcnpKSEZPb2N6ZERBL1pLUTdHbWo2dnZvCjlEUHRROWN2ekhVQzFjVmRDQUdBVHBSN3h3dmJHTEhNZ3VDcjUxVmYxRy9vUG8rbGZXTnFSc2J6UXZXYWVKcE0KR2p4aTFTVGl1MGE0UnpvRko0dnA5NXNTbTZvMENvakFRYURwTTVHQ3NQR3lFNThWUmF6bzFpVnhFeEVDZ1lCNwoybEl0QTI0ckNyd0NnbFZvZ3lJa0ExNDMwMlhWZ0l5R1cwNHBjMXBHczFaeDFtMG00SnZiSmJGUVQ1bEQ0RURFCmthaThmZUNKMlJpN2NuRGR4eFZCcEZsc3BhbnF3czdqOVhFNTVhcEZ1RmpKSWpNbGdSaXRwTXcrSTJEV1lFekcKazdUWldtSnhnTDdKYmxqRFIrZzVzZUtJVEw2c1VsdGd6WUI4OFdsMFp3S0JnR0I4N1ZRT3ZLQ2dDT0d5dmVGQwpIMitPb3g3bTA0Y2dtUmVvL0RoWDVsRnlhajIzV1J1NVVNUDhic1ZoNUlia1lad0FnbFpZOWphSVR4L1ptVDVHCnJydElkNktjM2FNcGJEZmxFY1hUdVNJVXpDSlJCYWxPOW04dlBQUlVhbHdFMmFPdWVWSi9KUWxTZWtLYUNMcjgKZXNnMGd6dUJTa0FZOFJZTllkeDdXUzZ6Ci0tLS0tRU5EIFBSSVZBVEUgS0VZLS0tLS0="
  # defaults for local runs
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  metrics_enabled14 = false
  metrics_enabled15 = false
  # defaults for local runs
  retry_limit17 = 3
  timeout_ms18 = 5000

  azure_storage_account_key_b64 = "ZlVyeDgvcmtsUDQxTWFQVmc5UGx5MzFaL2ZlaERKbEpzRVNGK3RoVERVRTBwN0NBTno0Rzhoczc5ckxnMjcrNkg1ZjRmbTF4ekljUlNYZ0V4TkRobGc9PQ=="
  metrics_enabled19 = false
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  retry_limit24 = 3
  metrics_enabled25 = false

  metrics_enabled26 = false
  region27 = "eu-west-1"
  region28 = "eu-west-1"
  retry_limit29 = 3
  retry_limit30 = 3
  retry_limit31 = 3
  region32 = "eu-west-1"
  retry_limit33 = 3
  retry_limit34 = 3

  region35 = "eu-west-1"
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  # defaults for local runs
  retry_limit39 = 3
  timeout_ms40 = 5000
  region41 = "eu-west-1"
  # defaults for local runs

  region43 = "eu-west-1"
  retry_limit44 = 3
  retry_limit45 = 3
  timeout_ms46 = 5000
  # defaults for local runs
  metrics_enabled48 = false
  timeout_ms49 = 5000
  retry_limit50 = 3
  metrics_enabled51 = false
  retry_limit52 = 3

  timeout_ms53 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled56 = false
  retry_limit57 = 3
  region58 = "eu-west-1"
  metrics_enabled59 = false
  timeout_ms60 = 5000

  github_access_token_b64 = "Z2hvX01vSmFGUm5VSXV1Z3RHRlY2Zjl5SmRiWGJJSXBQbDFuTmhUSQ=="
  region61 = "eu-west-1"
  retry_limit62 = 3
  region63 = "eu-west-1"
  region64 = "eu-west-1"
  timeout_ms65 = 5000
  metrics_enabled66 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled70 = false

  param_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucGxhdGZvcm0uaW50ZXJuYWwiLCJzdWIiOiI0ODI5ODE3OSIsImlhdCI6MTc1NzY2NjI1MCwiZXhwIjoxNzYwMjU4MjUwLCJqdGkiOiI0ODVhMDM1Ny03MDY0LTQxZjQtODdlZS1kZGFlZDlkYmM0YjkiLCJzY29w"
  param_1_b = "ZSI6IndyaXRlIn0.0mkTT6ZuBjvlBMpMhXV2nZwRLKi9flIOxvCXQJ4sllI"
  param_1 = "${local.param_1_a}${local.param_1_b}"
  param_2_a = "W5U0iAh36UXNzZyBvlsoOY4EPtszwJSzyr"
  param_2_b = "k7djKN185mFs"
  param_2 = "${local.param_2_a}${local.param_2_b}"
  metrics_enabled71 = false
  timeout_ms72 = 5000
  retry_limit73 = 3
}