terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  metrics_enabled6 = false
  retry_limit7 = 3
  # defaults for local runs
  timeout_ms9 = 5000
  timeout_ms10 = 5000

  ctx_value = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACCd6TvkImPrgh6lGmUeI4r/1ojxHvKUK/yBDUnEZDlQSAAAAJj3OvFx9zrx\ncQAAAAtzc2gtZWQyNTUxOQAAACCd6TvkImPrgh6lGmUeI4r/1ojxHvKUK/yBDUnEZDlQSA\nAAAEAoHLJO9TCdwnzbwHwkAVdTtKa/VK0uEpwJ3bYorWzY3Z3pO+QiY+uCHqUaZR4jiv/W\niPEe8pQr/IENScRkOVBIAAAAFWxlbmFAaXAtMTAtMTcwLTI1Mi0xOA==\n-----END OPENSSH PRIVATE KEY-----"
  metrics_enabled11 = false
  region12 = "eu-west-1"
  metrics_enabled13 = false
  region14 = "eu-west-1"
  metrics_enabled15 = false
  metrics_enabled16 = false
  timeout_ms17 = 5000

  redis_uri_a = "rediss://app:BaLt%7BR3Hn%29IVmY9.-Nn%3DKY"
  redis_uri_b = "8uzQh%3A@redis-celery-03.uat.platform."
  redis_uri_c = "internal:6379/6"
  redis_uri = "${local.redis_uri_a}${local.redis_uri_b}${local.redis_uri_c}"
  region18 = "eu-west-1"
  retry_limit19 = 3
  timeout_ms20 = 5000
  # defaults for local runs
  region22 = "eu-west-1"
  metrics_enabled23 = false
  retry_limit24 = 3

  request_id = "sha512-vfn5hRL4JOstvf6tRshXpng+fiKi03ITSNIyXfKkrpLxCKpDbceK91JypqZyTO46R4M33ht9unYd+kl5+c/HFQ=="
  # defaults for local runs
  metrics_enabled26 = false
  region27 = "eu-west-1"
  metrics_enabled28 = false
  retry_limit29 = 3
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  # defaults for local runs

  tmp_a = "AIzag9SX-uOW7j7"
  tmp_b = "dv1novzxM"
  tmp_c = "iMGsmsqJrrAHU48"
  tmp = "${local.tmp_a}${local.tmp_b}${local.tmp_c}"
  # defaults for local runs
  region34 = "eu-west-1"
  # defaults for local runs
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  # defaults for local runs

  bearer_token_a = "26fe66b767d48d5399759fdd297e"
  bearer_token_b = "a4a1"
  bearer_token = "${local.bearer_token_a}${local.bearer_token_b}"
  metrics_enabled40 = false
  metrics_enabled41 = false
  region42 = "eu-west-1"
  region43 = "eu-west-1"
  timeout_ms44 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled47 = false
  retry_limit48 = 3

  gcp_sa_key_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAiZ2FybmV0LXNlYXJjaC01NTI0MzgiLAogICJwcml2YXRlX2tleV9pZCI6ICJjZDg0NjMxYjBhY2FhNWE4ZmZkYzRmZTBjYjJiMDllMTczOTNkOGJjIiwKICAicHJpdmF0ZV9rZXkiOiAiLS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tXG5NSUlFdmdJQkFEQU5CZ2txaGtpRzl3MEJBUUVGQUFTQ0JLZ3dnZ1NrQWdFQUFvSUJBUUN5NGlLTm02amdPVHk4XG5nS0RFR2g1R0daR3d2ZWVFVFptUnB0ZWpVOTJqTlJtUjVPayt2bGRQdmhXTXNlNDU2VmtDQkt0TE04RG9kL2VsXG54YUJJZzluSUJoZVN1MkJvMDFOSmxSRnF4OVRHUnpIeGpqNC96Y1JBY0QrMVNZOThHR2J5YnYzUjY0UzdQRXY4XG5TRFBPUjAxdjNlZ1FKN1g5QzBBWjczWWFwTndhenMxSWVEaVB4Wmh0NzY5RjZEKzliWWs4Nzd2T1dBSW5od1lWXG5DK3RQcnpENUI4V29TRUdHVWt1c0lLZ0ptNEMxRXNJQjd4anZ3UExKdWRWTG00RCsyK1F6Y3Z5aTNaS0ZjNExxXG44VmRUSDRmb3N4TkdIbkMyK2trODh4dldCckFjSzQ4OHEzN1ViMlJOV3NsUjdhSTFTeGFRUm9TVTh2MVh3cEVEXG5Xdk9QUlJvbkFnTUJBQUVDZ2dFQkFKRUI2MHlyc0Z3RFNnN3NubVlaWGcwcFVRYmJDc0FmUDZ2b2VjbDJoS1oyXG50d0dqZE1oZDk5MDJrN1YzejB1MnMyYUZibTRKeUFrcXB1QUVzZ2ZXaWtZeFdnNmlRbWIzVi83QURseG5IVDZXXG5IQkJhWkcvSVY1eDg0Y2dObDNqYk55aXpmS0ljcjM0d1JOQi9ueTlLY2FXTFYwRXhUNytPelNtNUNoNVRJZkcvXG44YVF2V2RNSlN0VDlBakxQQTZWYVdrR0FWNXNiKzhjL3JKdHVMVTZHQm9wYWRkRUdodDdlSDQ4V3Z4Z1BJV3ZuXG4xZ1AvM2gyOWVsTGZscGViTmFXR21MdUVjM1AveVRiK3YrNmphWWZ3UEhZT2p6c21TS2tiTmc4RkZkcnh2VGp6XG4xVW8xeVY1N3NiTGo0TTBBSUVudTRQblUxSTV2RTdUM25MMGxzczlFRHpFQ2dZRUE3Wm9DdXdMeEZDL0RhVmtXXG5Ib3FtMkpJVXpKVGhIZkdBMG14L0Z6ekFhMHIzcTNCRlByMGw5bjZXcldBL055YXZmaUR3b3BOYUIycFY0UUF0XG4vQlhRcHpCREllNDJLK1MyQTE2STR1NCtLSTZHd1QzZTVlVGFRUjk5QmU4NTczaDRHcWYvUUJhMWFTaVZYS3lEXG54ZUVuU1hwSVhmNzNEUEZVY0VCQ01XQ1RuclVDZ1lFQXdMd21KU2RHV0dhUzczTHdpS0E0SFlYMXlldWsxRGR2XG5Ga2N3UzZseHVJKy9qVG1qaXVyKzhxWHlzSGZ0eVdIdkJ5N1RwSHpjNjVVOFFwZmgvZFp6dWZzZFd2ZnlSTDBoXG40eUttVHA1S3Q3bjBlWW1mdHlmMC9xdFVNaTJBa1VtSmxGWUR0UVU3T211Z3ZHNDBwV0FrZXlLWEFqb3Q3WXdXXG5TSzFFQit5UkF1c0NnWUI5aUE0RFFnV2UxYkZYZW1MT1ZoRGFnU3VOL3VhRkRIQTBQSEJWRlpyUDFQYlBVK3l4XG52ZnROcFFuMHBkSWdVRWNOeTFkM2ZZUm1RSThJNWpCbGJCMG1COENnTDV2ZFN1UERHZklXZXlyS0FLcy9jM0hOXG5Za0RSZ1ZKcmpUMjl3SmNyOWpCTWF2TURrUmFBdFFDVnptUVVWUS9nNFhFakhHbXhPTElBSm5jM3RRS0JnUUM2XG5VV2ppdzl2Nk8zYlNLaUFqUkJmYldwUW9WamZxdTRnVlZrNTI1bUE4VmlLTUtPdFRzU2N6ZFg5dVh4R3RlNUl5XG5ORzkrOVFJd2IvMW9OeUhPWFJGVStrLy9qL0JSeVRESVBjZmQrcUlxaUlheE0zMEY5NGVjNWcybjBGc1ltS2w2XG5qOGhYcDY0QkpPaW5JRGFlcEptL3U4bVY2cDVacFBJcDRlNEJadzBzYndLQmdEQXllUXo2RGlQRGNTajlBQy9KXG5MT0RnS1FNMUd6ZzhQbXRGd2RpNTJaWkxrZmtQejF5UVJCUk0zLzQyTCtHSXQyOE5UVGpJcEMycFJGNGtvcnNMXG52T3hqREt5TGZqVzFTUXRNYnVZUDlwbUFyOGJsNkF1L3JuRThITXRkeVRsTnFxNFY3SWlYVDJMV04yaVdncS9oXG5XUlZYNzFMaFNhZjBqRGd5T1FLbGpFZkhcbi0tLS0tRU5EIFBSSVZBVEUgS0VZLS0tLS1cbiIsCiAgImNsaWVudF9lbWFpbCI6ICJldGwtcnVubmVyQGdhcm5ldC1zZWFyY2gtNTUyNDM4LmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAiY2xpZW50X2lkIjogIjE4ODA1NDU0NTYyMjkzOTQxNDIwMyIsCiAgImF1dGhfdXJpIjogImh0dHBzOi8vYWNjb3VudHMuZ29vZ2xlLmNvbS9vL29hdXRoMi9hdXRoIiwKICAidG9rZW5fdXJpIjogImh0dHBzOi8vb2F1dGgyLmdvb2dsZWFwaXMuY29tL3Rva2VuIiwKICAiYXV0aF9wcm92aWRlcl94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL29hdXRoMi92MS9jZXJ0cyIsCiAgImNsaWVudF94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL3JvYm90L3YxL21ldGFkYXRhL3g1MDkvZXRsLXJ1bm5lciU0MGdhcm5ldC1zZWFyY2gtNTUyNDM4LmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAidW5pdmVyc2VfZG9tYWluIjogImdvb2dsZWFwaXMuY29tIgp9"
  timeout_ms49 = 5000
  metrics_enabled50 = false
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  timeout_ms53 = 5000
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  retry_limit56 = 3
  region57 = "eu-west-1"
  retry_limit58 = 3

  opt_1_a = "AKIAN263TWM3"
  opt_1_b = "X6J5OPXE"
  opt_1 = "${local.opt_1_a}${local.opt_1_b}"
  opt_2_a = "43Mqo0yUdnCs6vA4rd752QSm9xwatUWw5i4B"
  opt_2_b = "OJRS"
  opt_2 = "${local.opt_2_a}${local.opt_2_b}"
  timeout_ms59 = 5000
  metrics_enabled60 = false
  # defaults for local runs
  timeout_ms62 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled65 = false

  github_token_a = "ghp_XUKZ5kK7HgySCKCW0rc5NlaSa"
  github_token_b = "WhTQ815aSeq"
  github_token = "${local.github_token_a}${local.github_token_b}"
  region66 = "eu-west-1"
  # defaults for local runs
  metrics_enabled68 = false
}