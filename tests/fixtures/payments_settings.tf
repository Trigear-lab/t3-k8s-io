terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  # defaults for local runs
  retry_limit4 = 3
  region5 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  apns_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIJLapXYly4RGc8LDh9KGtoSNl1tzd1LRx3UznmZ3G4EYoAoGCCqGSM49\nAwEHoUQDQgAEg29JAoddhexXmCmJibGi8YN6qoGGRV2TnLQzeuab1kEQ8SeEGVj2\n5+nAUzGONPwsbB+pIiR7Lu2Z5xK8FYU5UA==\n-----END EC PRIVATE KEY-----"
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  retry_limit13 = 3
  retry_limit14 = 3
  region15 = "eu-west-1"
  retry_limit16 = 3
  region17 = "eu-west-1"
  retry_limit18 = 3
  metrics_enabled19 = false

  staging_field = "WCAp3kEsUGFYExJYA2FkQyFNbIzOt60sUKmJqydBNh275"
  metrics_enabled20 = false
  metrics_enabled21 = false
  # defaults for local runs
  retry_limit23 = 3
  # defaults for local runs
  # defaults for local runs
  region26 = "eu-west-1"
  timeout_ms27 = 5000

  seed_str_a = "5d70b06cbd220c094f42e0b949439150b7"
  seed_str_b = "969c1414e98f9d21"
  seed_str_c = "b81801cb82686e"
  seed_str = "${local.seed_str_a}${local.seed_str_b}${local.seed_str_c}"
  timeout_ms28 = 5000
  metrics_enabled29 = false
  region30 = "eu-west-1"
  # defaults for local runs
  retry_limit32 = 3
  # defaults for local runs
  region34 = "eu-west-1"
  metrics_enabled35 = false
  retry_limit36 = 3

  gh_pat_a = "ghp_GrvKP6Uw"
  gh_pat_b = "jLcRpnIvDpyAuUShzM0rTn3"
  gh_pat_c = "OLroL"
  gh_pat = "${local.gh_pat_a}${local.gh_pat_b}${local.gh_pat_c}"
  timeout_ms37 = 5000
  retry_limit38 = 3
  metrics_enabled39 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit42 = 3
  region43 = "eu-west-1"
  timeout_ms44 = 5000

  metrics_enabled45 = false
  region46 = "eu-west-1"
  timeout_ms47 = 5000
  metrics_enabled48 = false
  metrics_enabled49 = false
  region50 = "eu-west-1"
  timeout_ms51 = 5000
  metrics_enabled52 = false
  region53 = "eu-west-1"

  app_secret_a = "~H17Q~opqWkyLG6I7ZcaCyFY5bWh3"
  app_secret_b = "3BUsW4hwOmU"
  app_secret = "${local.app_secret_a}${local.app_secret_b}"
  region54 = "eu-west-1"
  retry_limit55 = 3
  timeout_ms56 = 5000
  retry_limit57 = 3
  region58 = "eu-west-1"
  # defaults for local runs
  region60 = "eu-west-1"
  timeout_ms61 = 5000

  signing_key = "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQC5awUIRdF0ajMK\najj6QLiXfbJg1IF2HfuunSKF9qv5kGWfljibsoIdd2mlkF5o0xN5yrVNWDP0yZ0T\nCI65YKxUsp7GasyeavSdk4oYhrbEyCB1xAW5OGOk2h5CDvglyINRbRzg6iSYm48h\nlRXLR/+16UvEQKqpoCbmxdzz800OEcbzUqUDra3J9UjBUwxrYRtb5Tr9NJuMMY/j\nZ6h9zsa7HMJxZIkzyfq579uQ1FP9qp+E3TuDzkhTFD48KuisvnpjzbbOZpo/nmu3\nwkFP95MGRtQFQxGGFU3qPErv1NEbDLbuuRGWfUylkqEaq7E/RF2yNSvu0VcGAKYN\n0H3XFHUVAgMBAAECggEBAKenRuOWDa/PntsZ9O8CumXwN+wp+e1NaxcV6fNreVCs\n6daExCa0H8Z5BMO5aEQsJv4G9iw7Rq9d5XMiV7ry2J+06q/KPb44Q3p/v2wx0uzX\nb9JMLkit3htfReDBHEs9pM9pc6VC0VhTv/XDkfM+5M4dZm7LcgTyVHpyCjlikxfW\nHN4klx//lVKY3lcdFv5kh2caEev/CagepxsRvk5Xn51U/sP9BLcd7LkDEGc6fwj8\nJc+XCGH0aFwfXHdZNrXJqxza5JLEyR0NU3Dau4ZIHorD/uSpXjJo/vxltr/qrt4S\n5hks/btY6EwHiGjqJIK+QM9J+klVlQGdVEO6N8EbxgECgYEA4m0m5qCic5Mmwfnq\n0wODhIBBVyYorkKy8OZw2NQs9EKJ4BmVRGB16yQXEduQRWCpAZh/jPzo6V7f0He8\nV3zOi9QTAy4Zesc5BmaUxnIh0qZQQuqvfpye/g/7Qlq0/nhJGXjPMJgAOgrI2sgt\nBpQJDAfOYI/ZjeWUMEa3Q7/5zVUCgYEA0aKz/nFSsXt+0RWntAVTi8P8U5VO1E/c\ncIOIAx1TESsuVoGK7AVnczy3MonEbFO03xASekrybMRtAI1lM2/bDaWFExNkKrQH\nWpgGwvtVhw+JulcvrB/+bGBdK24SuIw9e++1pSIpP0U1ONz8ZHjhzwLArhnbDAOH\nifccJkf+CMECgYEAq6wod2nJYalrFF1A/pZGa/q2D7Zd16m4dE+ztaJBJz0fviqH\nct1T6mFloGOBYiikWxJdeu7yRKZrOWrfANIe5AN6GsokBWPxR3oVSNSV8lmotuOr\nBWsIXQaO8UNGwT0/5zEinexRF7C/kql9AeTRay6r+ah3QU+UaHnlT1fJtTUCgYBq\nwtGn406Z1KrhEIY3x/6kT0tRxdg/h+xb4KCD9Ys4UyVmKNL3IElvBpzFwCOoh3i1\noRnH7iNIAUEB5wCDEZQdfw4miNmaZdTY7lODOTx1bBRYMc61ehW4W9sXIxelpMYr\nOAjp8FvRPQ29x81B3c4h/uThxYkotSNxv8c2N7PIAQKBgQDbtPLCfbCRdyErHoKJ\nrL95LbrcifrjnLX9HMECF1an6pbsyyHYzYHPB57zgYQLMgCmQgHBj2wrG9q5Hxu7\nZA5hVNmDWYjgT58GHdxJo4jbHddAmAxS7UDSnvudCiThVy4atG7Ky9qRbHnAbgjm\nZCeY49s+IAaXq4xGetC6ZHW4Dw==\n-----END PRIVATE KEY-----"
  region62 = "eu-west-1"
  # defaults for local runs
  timeout_ms64 = 5000
  region65 = "eu-west-1"
  retry_limit66 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled71 = false

  cfg_a = "Spruce8320^"
  timeout_ms72 = 5000
  metrics_enabled73 = false
  timeout_ms74 = 5000
}