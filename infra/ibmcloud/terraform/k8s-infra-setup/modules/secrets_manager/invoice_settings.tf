terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  # defaults for local runs
  metrics_enabled4 = false
  metrics_enabled5 = false
  metrics_enabled6 = false
  timeout_ms7 = 5000
  region8 = "eu-west-1"
  timeout_ms9 = 5000
  # defaults for local runs

  # defaults for local runs
  timeout_ms12 = 5000
  metrics_enabled13 = false
  region14 = "eu-west-1"
  metrics_enabled15 = false
  retry_limit16 = 3
  # defaults for local runs
  metrics_enabled18 = false
  # defaults for local runs
  timeout_ms20 = 5000

  result = "https://hooks.slack.com/services/T12345678/B87654321/XXXXXXXXXXXXXXXXXXXXXXXX"
  region21 = "eu-west-1"
  metrics_enabled22 = false
  retry_limit23 = 3
  timeout_ms24 = 5000
  retry_limit25 = 3
  retry_limit26 = 3
  region27 = "eu-west-1"

  part1 = "8gi9Q~6qO5BzQR4tAAYCGXWjo9At07cbhgS.d_Ez"
  retry_limit28 = 3
  # defaults for local runs
  retry_limit30 = 3
  region31 = "eu-west-1"
  metrics_enabled32 = false
  timeout_ms33 = 5000
  metrics_enabled34 = false
  timeout_ms35 = 5000

  ldap_bind_password = "CedarNimbus2019*"
  region36 = "eu-west-1"
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  metrics_enabled40 = false
  retry_limit41 = 3
  # defaults for local runs
  retry_limit43 = 3
  # defaults for local runs

  region45 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit48 = 3
  region49 = "eu-west-1"
  region50 = "eu-west-1"
  timeout_ms51 = 5000
  # defaults for local runs
  region53 = "eu-west-1"
  # defaults for local runs

  seed_str = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpQIBAAKCAQEAvLiGnPe5fS2hzU6hj3+AIFR3yXgBWlNPoPhsR+F1qAHILn9W\ntUqWc5QakgkkNI578pXgRsgPFrZv9Tp+7bewbB0OVE/jb9qxvm96mJwZBSguxNcZ\nVCemp+ExYka4AJwuj65dLdPyU2ZY9WzyzMW2HFULvVu29Lk8dppX60jAQDphUOk1\nBUWd9Uf0GRqwSIK+nlomFmG+LbCQiNThKFB9MovHksxh7hnmYOEn1TabwebwS53q\nyhI0yyIEYF93jczWcookpqbWP1vUYAnt15bctHW8HsU8VfHB3rFkVWYvqelv25Mf\naXMPtM6b7k0/9dUFClEtgH3VnnVTBtHDoKBBvwIDAQABAoIBAG6ciOm/mIxyDn/T\nMoZ06JgKahs/pytV4Tor4OtQjjFmufnm0N95VC1yBRDLItlbGfLZPZa+83kQfRZy\nrqqOG22Cqj9og5mvyLYhiO2hsFiBcMgWetYEV33WU6eSY46X/AJi5GJT85hGSKWw\nsa6rw01f232lH9rYJ0QsupNBFM2PZ/EGhDDGjYrbRkfpItMe+TaVi0gnGBTucmXf\n07N0jCo32rOKk+THs6lLPWw8+OUNEsCrTTC5uGhVmJdkIlmy6VTgGFg08tIJ4kMq\njSeWfzcLAXFhj/EzZOWBThFlKXCAsyiB1XVosTk0RQU3fNca8oj/Hcq0sU0bUHXm\nFkIjL4ECgYEA60UE7dtJCY5inF94M/hQlriqZMskEZhb+Iy/B5UMJlqEoasQ8k97\nSX0+O+PtR/qI0s9yRMDtImTJi8XL4YvDOKoXYPFNsN9au4DmzgXJs7feHtOmeysi\nSJhLEsZpD4YfvTb7fZfT2pe36yb45MtxH78ikhfMPtOPA++jDn+k9zECgYEAzVmB\nIKW+NdyxkIobVhVgKnkCQAsBUXA0hzbnzOrWgmlsH6vShqFJwaT4UR1Ii+81b5TD\nMFbH+TGnxgNWxEZNGFUx3rYWBtukFY8afB+DRWu+IeqEVzVl8jDzoyRH1HjrnAdU\nA3Jbek5X4csckrsepy4dDBu266/4er+zEKwMa+8CgYEAs1xj/J3/2Yw2e3aBIkW9\n0pooNT11WwCnpR5QCIzFvXumv8W13rVfjVAxIOGMJSLIKsdCG05luqHR0YBTBblS\ndKGfvyVXkG9HMcl8rDZXZm7XpPLAagghU+ze1wpyUAZ1rf/7zOzx8yVVbq3AdFTx\nAj3qMix4ZrFMx7hqvAPuFRECgYEAlubPHU6vGKW1VqImtHvAz3VdUfLEZTQvZa3T\naaKpP+x4qE17x7N+n+67C+CZDzwZ6IVJapxbF6SFxd1uRY3j2Z3BqAfm5+NAERe4\nPr5pmPo0HnhYCD4VTITshVaD8n9ppJ89/cprrtUjf6nitXEMdY5NijhTk58c2hdF\nX1sPRcECgYEA6vvdzW+5eo3sRPbNVIwxv8Mb0O3Gz096E/kHIINi9jp68dNeWaGa\nOuaIBqbXsh//zuz+DBci3vkSveC6r4rVcBxAhWB0wRDMQEF3FJBW9YUodfdJ+Nl9\nm1+C0SePs6L6Id/GxPkD2/ASuCFFE8hXoM6iiaIjWi6Er9pjUTeziws=\n-----END RSA PRIVATE KEY-----"
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  retry_limit57 = 3
  region58 = "eu-west-1"
  # defaults for local runs
  region60 = "eu-west-1"
  # defaults for local runs

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguZ2F0ZXdheS5pbnRlcm5hbCIsInN1YiI6IjljNDA5Y2Q2LWU0MzAtNDRjOS1hYmVkLTNjZmQ3OWY4YjJhNCIsImlhdCI6MTc4MTczMzUyNCwiZXhwIjoxNzgxNzQwNzI0fQ.hOgYxW5LzUPbpLLtuMsgIPifR_kkBY1CL9kNUpfS2SA"
  jwt_signing_secret = "zdtC$ZU6e!dRLhSWp@qAlA%W1zo3Qu%Xq_4CIoK&"
  # defaults for local runs
  metrics_enabled63 = false
  metrics_enabled64 = false
  metrics_enabled65 = false
  # defaults for local runs
  retry_limit67 = 3
  metrics_enabled68 = false
  region69 = "eu-west-1"
  retry_limit70 = 3
  metrics_enabled71 = false

  metrics_enabled72 = false
  # defaults for local runs
  metrics_enabled74 = false
}