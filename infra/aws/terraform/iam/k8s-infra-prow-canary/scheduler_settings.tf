terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  metrics_enabled2 = false
  # defaults for local runs
  region4 = "eu-west-1"
  # defaults for local runs
  metrics_enabled6 = false
  timeout_ms7 = 5000
  metrics_enabled8 = false
  region9 = "eu-west-1"

  tls_key_b64 = "LS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tCk1JSUV2Z0lCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktnd2dnU2tBZ0VBQW9JQkFRQzJaQlMwc040N1k5Z2cKa0JpVU8rSGZyb1k3VTRrUGQ0TmhJN2k5amxmbUxVRTMrUEp3VzdvT1BTbTBDNlBtaU9DSU4rOEo4MkRjLzBvdgpXb0IyOCt3ZWJkUDdVcEFNR1VzdjNoSVc2UkJYWklkajVuZDRoRldWbHZOS1dtSkQ2WFhGUE1lUFBOdHJkaHJDCnRtYlRKWTdycktLRTRWdVVmT0RDWHZtRXkrWVJiNmt4MXBIN2VnYXQvc0EySlBrSTI1bUpVdE5oamk5TVZNRnMKZ3ZSdUxsMHgwRDgrNWJ1NVVnUWc1dWQwY0RpbU90UDcvVHNhSHBZRkxZWDBFcGJBaVVHY3dZa1doTHNoQjdVWAowZWRVYU5mT3R0MlY1dUxzb3gwQ3RGanF3WTE5UlJqcHZiVGtLNE9TV1JSbTJZSUVBdzNVMGxUOXhjb0o3TytmClVHcUcvTWMzQWdNQkFBRUNnZ0VCQUpGUFdPUEFTYjE5UlhKait3RVdXRlV5SVVWZ3YwQ3dVZDV4YkR5eEREeVkKNzIzZGk2R1NvciszWU9OTnBzNERYUWVKc0lyMytNTDVMU3hlNlJ4Y0oxRHk1VUZFdlBpMnFoMC95cCt3SFZIVApDTDdCbll0SnV6bkxvcGNwUFVLbjNDbEF6Q2pGTG5jR0NEbjZ3aDhVdkRIdFB5bW90YUt1Znc2OFJnVFR3YjgvCkkzZlVLTFZtakVyaFNPTElmT0djVzlndDQ0cDJaWEtoUXgrQVg0SFlnbjZwejNoMXFXRUJ6NFpLMnpmNFB2SWwKcFdPQlJHWmVpOWJkcENkNWttcTFacE51eE5lT3BuYnQ0TFl2VjNKaXJRelFFbVVmMlVqZ2hYUnlaNDBhUVUxSQpyMXdrbkJta0ZnZzFSNU0rNEZpb05RSTMxTWRjYllqdVI5UC9KY3U0bDlFQ2dZRUEyUnA3U1FjMVVMRjcxNDRmClJpM1lzYlNKWTAxMnFrYkZKTU5WaVRqbVdzZ2JsSmZyUERJekJNbEp0NzNUNWlSUHIzYmZpSUl5RmtZdjlrcUkKYjh3dEkxMjI2MXBRK3oxampHQ09lN3NKTVZCdisvRmlXSklpVFJuZ3pQVjYyRktqc1ZPUzJ5Z0FQaFFoMGliWQpsK2ZqSjc0b0tnWE1oRGRBa2ZHb2FaMkl2cThDZ1lFQTF4Ri8xRW9qWHoyU1BkcjJhR215ZEgyVUlRR1ZXSGZVCjRmWCt2Z09DeTI0Tm5iWkJiampNdTM1K0xXWmo5bm4wQW5HRk9zNG45aVE2NDBINjMxMVM4cnBrNmNudTJrTzEKZFdTN0kzVXk0UVhXMG80ZjQ4a1UwblJNTDFRSmpQZ1pyVU9OVmZTL3FFSHExUDAzdWlCbHRaRUJSNE5QbGViYQozTGt0ck1XMVlma0NnWUFlaTloTzFTSE9RYnFnQUpJcjZLVjFrMlpGUDQvenMxTm5zY2dtTDRoUnU1Z04xelkwCjJRZE9wQmVvTDZCUjRFZ0o4eHJPZFNzZzhTMHNaUjQvUktZUk5NMVkzZk5JOWtFOGJoVitHVG5ZNDIxdU1HOWEKOE95OGxtaUh6ZjVEMDVUT2pXaTdSeXlKajRHV3RQcUNuUkRiOWFobkNUdldXb1BPUlFjaUhSVXhad0tCZ0g2UApON0FQYUwxVkdFZjZJR0xWUUVTNDJZQ0swLzNabHBiYUVleHpXSGFwN3ExT1lUYWhpaWtUaU9EaWpoU3ZNMTUwCnV6Z2R0UHB0MjVGOGRFc1pPZ1RJbHpYVXRSQVFKQ3BPK3FrbEFLbldxOUgvL05nb3JtNGlMZXIwQXlMSHBTU0cKeWhjNURjZlA4b2NmODdrOTgxeGpWbU5rN0dLRUZXc3FOYXlrTTliUkFvR0JBSmxVMDZDcU04aFNabFNwcGhxdwpHNHRRZW00ckcweUI2RTFzdEkzUENWeVpjeGQ2SWZNK2NHeXJ5QlJCeEZnaWk1Q0tPYm13T1VIV1VaQmlXTTJqCnVxUEFLcXpnaHhhS25zZlk5NmEzTmpnMWRUMzhxV3VJQ3MvTHd5aGdOT01EdkdGU0RXaUYveVRtOWs1MUdhTFoKSnhGWUJEQldKUllWWXc5c0htU0k5NlViCi0tLS0tRU5EIFBSSVZBVEUgS0VZLS0tLS0="
  timeout_ms10 = 5000
  retry_limit11 = 3
  # defaults for local runs
  timeout_ms13 = 5000
  region14 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled17 = false
  retry_limit18 = 3

  param = "https://hooks.slack.com/services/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"
  retry_limit19 = 3
  region20 = "eu-west-1"
  region21 = "eu-west-1"
  retry_limit22 = 3
  metrics_enabled23 = false
  retry_limit24 = 3
  region25 = "eu-west-1"
  retry_limit26 = 3

  extra_b64 = "bXlzcWw6Ly9hbmFseXRpY3Nfcm86UFhGaE9OSW1yNUQxZ29GTDlrQXZtR2luM2VFQG15c3FsLWJpbGxpbmctMDcucWEucGxhdGZvcm0uaW50ZXJuYWw6MzMwNi93b3JkcHJlc3M/c3NsLW1vZGU9UkVRVUlSRUQ="
  retry_limit27 = 3
  region28 = "eu-west-1"
  retry_limit29 = 3
  metrics_enabled30 = false
  retry_limit31 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit34 = 3
  region35 = "eu-west-1"

  github_app_installation_token = "ghs_qAeA370LCRVdKCaU1U5J00AdmB4H363MFoB7"
  region36 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled39 = false
  # defaults for local runs
  timeout_ms41 = 5000
  timeout_ms42 = 5000

  part1 = "postgres://etl_loader:qyCkWKo57JzHsFrXnD2l6YN@pg-ledger-06.qa.infra.internal:5432/reporting"
  timeout_ms43 = 5000
  metrics_enabled44 = false
  retry_limit45 = 3
  timeout_ms46 = 5000
  # defaults for local runs
  timeout_ms48 = 5000
  retry_limit49 = 3
  timeout_ms50 = 5000
  retry_limit51 = 3

  slack_bot_token = "xoxb-5953267332240-198473900395-AhTCptZiwxnhXcPAfYMfmNUk"
  retry_limit52 = 3
  timeout_ms53 = 5000
  metrics_enabled54 = false
  # defaults for local runs
  # defaults for local runs
  region57 = "eu-west-1"
  metrics_enabled58 = false
  # defaults for local runs
  metrics_enabled60 = false
  # defaults for local runs

  atlas_uri_a = "mongodb+srv://analytics_ro:V1VQelfVRWYU6kjKXlHu@staging-cluster.ow6ni.mongodb.net/?retryWrites=true&w"
  atlas_uri_b = "=majori"
  atlas_uri_c = "ty&appName=customers-api"
  atlas_uri = "${local.atlas_uri_a}${local.atlas_uri_b}${local.atlas_uri_c}"
  retry_limit62 = 3
  metrics_enabled63 = false
  region64 = "eu-west-1"
  metrics_enabled65 = false
  retry_limit66 = 3
  region67 = "eu-west-1"
  region68 = "eu-west-1"

  gh_token = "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"
  metrics_enabled69 = false
  metrics_enabled70 = false
  # defaults for local runs
}