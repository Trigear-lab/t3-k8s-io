terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  metrics_enabled2 = false
  # defaults for local runs
  timeout_ms4 = 5000
  metrics_enabled5 = false
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled10 = false

  region11 = "eu-west-1"
  region12 = "eu-west-1"
  metrics_enabled13 = false
  retry_limit14 = 3
  retry_limit15 = 3
  metrics_enabled16 = false
  # defaults for local runs
  region18 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwcz"
  jwt_token_b = "ovL2lkLmdhdGV3YXkuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoiNzU1NTkwNjMiLCJhdWQiOiJvcmRlcnMtYXBpIiwiaWF0IjoxNzY5NDI5NzI1LCJleHAiOjE3Njk0NTg1MjV9.dIOi0eoRgvPjwx5wCqzukgjxPJv3YoICrvQ9ESeVDQQ"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "quZtGiT5#@V~FZC2^hSr"
  jwt_signing_secret_b = "^xxa~!9D74VuyY0o"
  jwt_signing_secret_c = "4$r@nedl3VTr.Na+L"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  region19 = "eu-west-1"
  region20 = "eu-west-1"
  retry_limit21 = 3
  metrics_enabled22 = false
  retry_limit23 = 3
  timeout_ms24 = 5000
  # defaults for local runs

  east_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguZ2F0ZXdheS5pbnRlcm5hbCIsInN1YiI6IjU0MzMyNTEzIiwiYXVkIjoiaW50ZXJuYWwtdG9vbHMiLCJpYXQiOjE3NTk0NzAzNDUsImV4cCI6MTc1OTQ3MTI0NSwianRpIjoiMmIzOTU1OTMtYjYwNy00YWRiLWI5MWQtNzE1OTM4ZTY5OWU4Iiwic2NvcGUiOiJvcmRlcnM6cmVhZCByZWFkIG9yZGVyczp3cml0ZSJ9.d3Z-VvPY8AuShfE4IyOv5ueCopsCuhrg0jmIDXQDelI"
  west_jwt_signing_secret = "kiY_%21~MlJjkLo2iNs%2B-J9u%23dIXTO%23i17jD3NdP1poRol5oREr%215y%40Y%261_ZH21nV"
  # defaults for local runs
  timeout_ms27 = 5000
  region28 = "eu-west-1"
  retry_limit29 = 3
  # defaults for local runs
  region31 = "eu-west-1"
  region32 = "eu-west-1"
  timeout_ms33 = 5000

  extra = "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"
  region34 = "eu-west-1"
  region35 = "eu-west-1"
  # defaults for local runs
  timeout_ms37 = 5000
  # defaults for local runs
  retry_limit39 = 3
  retry_limit40 = 3

  gcp_sa_key_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAiYXRsYXMtYmlsbGluZy0xNjkwNDgiLAogICJwcml2YXRlX2tleV9pZCI6ICI5NzNlYmY3NzU3MmU1N2JjODRiODUxZTFhZTdlOGJjYTgwNDMxMDE1IiwKICAicHJpdmF0ZV9rZXkiOiAiLS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tXG5NSUlFdlFJQkFEQU5CZ2txaGtpRzl3MEJBUUVGQUFTQ0JLY3dnZ1NqQWdFQUFvSUJBUURtZERPeFl5bitmMjZDXG5MR2YrNVJnVG0xM3RWRUJPWnRwOG1lOTlBUFpyMVdEaWl4UWRoSDZkSVR4NnJsWGhHUHJDblAwUVYyLy9pL253XG5vaU5Ua2FhNlgrUzFIQitad3VYVGlROFcyQlZtcHlJakVOYkVXajVpSythLy9Gb2hoL3VoL3hudTBkNEFxL25xXG5rZ1Jpby9KeWtTUjBlUlpGT1JrbWlwMDVBc25zajN6RzlqUVhIdmdzTTlndzhCQXFIOFhZNmNJOTdOclEyWlhRXG5Zc0ZUajBkZC9wVWFQNzN6UTJWZjZDZ3pjSEZSV0s5QzZNNHNnRXNnU3BudHlRQlF4cDBlZmcvQ1BobDhUQ1lYXG5vWVZEQlZwdThSekNRY0Q2dGp4enpqOXQzMWt1QWQ4cnRZUGFxTSt3Zmg1RDFCaTZCTGRocVY0MXhMbVRISmhnXG52VWx3UlI5NUFnTUJBQUVDZ2dFQWZRZG1WRU1jc1hxcGxlNUpyYnpWUnkzdjA2YjJESk00em9rbHFZZ3dLV2ptXG4yNEhoTS9LQ1R2V05QbkgvSGRUVGwycGMwZFRlYXFLaXc2N3p3NDh1Q2NlazZhMk1aM3VaL1I1TEZYVytocWIrXG5tayswZFdzUWxXcUVFbnp5MldaUld4NXdEMlhGTUZBZGt1b05md2E3cnZTWDlxa0xNQnMrVGU2K1JnUUJVVm12XG4vKzcveHJiUXEzUkZxY0dlMUQ5Rm1ZcWhuTU0yb3pqQ21TcnFzUzY5bm5BYVhVaW9jWEYvdHI3d3JQallVQkhmXG5GeWJuWFd1bk1VZUUvYjJocWNRRXVTQ1ptbStFOU1zQTFkU1BxQUJRUUpvSlczZEVmQk1HZG9MeE5CYkQ0K2g4XG4waVp6WUJBNGZabHZncVlOSkZ5dTN3T2Qyc0hoczQ3V3FJaWl1ZTUyQVFLQmdRRDdNVW9idGZjU1A2Z1FNRXdsXG44YmR0YmVzVmV0MzdKSXZ0K3A2T2J3UEFFcU9EQWFBU0RSc0NTRXdRQ3gwZUlNSmRnYVRqSGxya3JYcjFYTmhlXG5qVW83elprOW5HQmI3TVJWT2VnbGhvRndZdzArMS9XK3J6RzQ3STdsNmN2RTNoMlMyWVBKUVc2S0dsR2ZRbHRDXG5xazEzaUVXYWxwZkdBTGRDQ2dNcmU2aGZzUUtCZ1FEcTNVM2RhaENwU05BemZ6aEpWUVR4ekltY1E1MGVsUzU3XG5OZU9CU045bTFDUkNXcm5XZ2VScFhtaXc4TFBTdy84dlZQNDcxZjV1QzN5OXVsMGYyay9XaGJQdG9UVDZuUmh2XG5tbzJsT2RLZk1Ja2E1dXhBSWU4NkcySDRDVDhKeEQxWFk5TXJMK0dtdmxYZmlxSXFTSEFlckphZU9RWnhhbm5FXG40RlkzWlZxMlNRS0JnRHQwZHk0SDYrc04xaUcrek1kT1p6UW5pRFVWVitWUnlTMFMzT1Nwc2lHTVI5ZUNVdmp5XG4wU25CSXYvSklhTTM3Y2xrSGpzRHZFL1VILzVqYzNNdHpoeEpsYlBYaDVjNmUxNFF6cm5URkdBZGtjMEdJTXg1XG5lek5pQ3BDd3ZlSmpFR3pwdngrcnRSWkxGSGExcGhRcGF4eVh6S0hDY3pvU2dVM0lRT2ZSNVJDQkFvR0JBTVUvXG5GeVhjN2lFK0JaMDZPd3RiVzh1Mis5dEE3YlBCbGtmaitpMmFCZ1ZXSlIyVkZINFNtTUhsaUFjU0gvUGlwMjRZXG44MnROVFdFZVJLVVMzeUxoTml2MEhpaDBPd28rNVViVmhpQTliNlpDSE9ON0RPN1BrUm83NVF0cXVJWjdTUWtiXG56VDEzK1FzUXp3M3VZRU1pa3djdjYwNzJsWEtxK1psZXp3bTNGWGdCQW9HQU43NHF6MGlwUWRtS2tTbUNYQk4wXG5VYmYycGY2VHovb0dtN3pBWkJvSG8wNHhGUHR3NUZodW1mMEhhbHlDVGNqQTJNVVJkQVl2WXUyQVBBMzduT2JjXG4wdlhnL2xoODMyR3N2aVFNblROM1pyWXluWEdXOTVCa04xZ0QxN1dYRUJ2NGlYcnlvTGpITTd2cFVvT0ZKcHhmXG5RNnVTWHZkbzZPNVlmS0RvclhBZ2ZLTT1cbi0tLS0tRU5EIFBSSVZBVEUgS0VZLS0tLS1cbiIsCiAgImNsaWVudF9lbWFpbCI6ICJldGwtcnVubmVyQGF0bGFzLWJpbGxpbmctMTY5MDQ4LmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAiY2xpZW50X2lkIjogIjE0MTkzMDI4MDgwMDM5OTAzOTQ1OSIsCiAgImF1dGhfdXJpIjogImh0dHBzOi8vYWNjb3VudHMuZ29vZ2xlLmNvbS9vL29hdXRoMi9hdXRoIiwKICAidG9rZW5fdXJpIjogImh0dHBzOi8vb2F1dGgyLmdvb2dsZWFwaXMuY29tL3Rva2VuIiwKICAiYXV0aF9wcm92aWRlcl94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL29hdXRoMi92MS9jZXJ0cyIsCiAgImNsaWVudF94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL3JvYm90L3YxL21ldGFkYXRhL3g1MDkvZXRsLXJ1bm5lciU0MGF0bGFzLWJpbGxpbmctMTY5MDQ4LmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAidW5pdmVyc2VfZG9tYWluIjogImdvb2dsZWFwaXMuY29tIgp9"
  retry_limit41 = 3
  retry_limit42 = 3
  # defaults for local runs
  metrics_enabled44 = false
  region45 = "eu-west-1"
  metrics_enabled46 = false
  timeout_ms47 = 5000
  metrics_enabled48 = false
  # defaults for local runs
  # defaults for local runs

  private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIOd9pipQ1ptkAgCbOp3fOL+Ry9ELmQ2qnZzwIb3fqtapoAoGCCqGSM49\nAwEHoUQDQgAEYCGJ3kec4282Q+CRnPq+kZl5RJ8uzL63qeQBQfyeDGZ5Tu9V/s9c\nliV2Mr5sfWAFidp+rUhsWXvHM093PzbBDg==\n-----END EC PRIVATE KEY-----"
  # defaults for local runs
  retry_limit52 = 3
  region53 = "eu-west-1"
  timeout_ms54 = 5000
  # defaults for local runs
  metrics_enabled56 = false
  # defaults for local runs

  retry_limit58 = 3
  region59 = "eu-west-1"
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  metrics_enabled62 = false
  retry_limit63 = 3
  timeout_ms64 = 5000
  # defaults for local runs
  metrics_enabled66 = false

  blob_sas_b64 = "c3Y9MjAyMS0wOC0wNiZzcz1iZiZzcnQ9c2NvJnNwPXJ3JnNlPTIwMjEtMDktMDVUMTYlM0EyNSUzQTAwWiZzdD0yMDIxLTA4LTI5VDE2JTNBMjQlM0ExOVomc3ByPWh0dHBzJnNpZz1ZMVZTOEEzZjRIJTJCZ2FWbSUyRjJEM3hLTElOYWcxU3VSbGVCem1KT2ZEaXA4YyUzRA=="
  metrics_enabled67 = false
  retry_limit68 = 3
  region69 = "eu-west-1"
}