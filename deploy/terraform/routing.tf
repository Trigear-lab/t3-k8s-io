terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  region3 = "eu-west-1"
  retry_limit4 = 3
  retry_limit5 = 3
  retry_limit6 = 3
  timeout_ms7 = 5000
  region8 = "eu-west-1"
  timeout_ms9 = 5000
  timeout_ms10 = 5000

  admin_password = "ib%231p4UQ%3DHfj2%3FCtlf%40ahjS"
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  timeout_ms13 = 5000
  metrics_enabled14 = false
  timeout_ms15 = 5000
  region16 = "eu-west-1"
  timeout_ms17 = 5000

  azure_sas = "sv=2020-12-06&ss=ft&srt=c&sp=rwl&se=2022-07-19T00:53:27Z&st=2021-07-19T00:53:02Z&spr=https&sig=QvpnOWBUheiZedistjov4LT3%2FkIRwbFicQkr3kvyfoE%3D"
  retry_limit18 = 3
  region19 = "eu-west-1"
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  metrics_enabled23 = false
  metrics_enabled24 = false

  blob_sas_b64 = "c3Y9MjAyNS0wNS0wNSZzcz1iZnF0JnNydD1vJnNwPXJsJnNlPTIwMjYtMDQtMDlUMjAlM0E0OSUzQTA5WiZzdD0yMDI2LTA0LTA5VDEyJTNBNDglM0E0OVomc3ByPWh0dHBzJnNpZz1Va29OZmVsQmYzVEo4Y1pOYyUyQlJwaDVobW55dnIlMkZZRTF3SnRTTkxTM29payUzRA=="
  retry_limit25 = 3
  retry_limit26 = 3
  region27 = "eu-west-1"
  metrics_enabled28 = false
  metrics_enabled29 = false
  metrics_enabled30 = false
  timeout_ms31 = 5000

  data_1_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKbllYUmxkMkY1TFdGMWRHZ2lMQ0p6ZFdJaU9pSTVNamt4TWpFMU55MHhOVEV3TFRSaVl6QXRZVEpqTXkxbE5HWTVPV1l5TWpRME1HRWlMQ0poZFdRaU9pSnBiblJsY201aGJDMTBiMjlzY3lJc0ltbGhkQ0k2TVRjMU1UTXlNVEl4TkN3aVpYaHdJam94TnpVeE16SXlNVEUwTENKelkyOXdaU0k2SW5keWFYUmxJbjAubHpEMENIRzE1cnNlT1l2WGl0c1hJWTgxSjFjRjZYdUVuNjFPdXJZMUwzQQ=="
  data_2_b64 = "eWNFRWhJYmgyMmgwaUtRZmZuaGNDOTllMlZTZTRjN3NzdTNSanM4"
  region32 = "eu-west-1"
  metrics_enabled33 = false
  timeout_ms34 = 5000
  timeout_ms35 = 5000
  # defaults for local runs
  timeout_ms37 = 5000
  region38 = "eu-west-1"

  val = "mysql://catalog_rw:76PRpvWTXQFcoKOMylb0ueZw6N@search-prod-mysql.kql3qqv2qat7.ca-central-1.rds.amazonaws.com:3306/inventory"
  region39 = "eu-west-1"
  retry_limit40 = 3
  metrics_enabled41 = false
  retry_limit42 = 3
  metrics_enabled43 = false
  timeout_ms44 = 5000
  timeout_ms45 = 5000

  slack_bot_token = "xoxb-798456859786-516877798505-qguCxNmCvfllXwAPZ3pjnSph"
  retry_limit46 = 3
  retry_limit47 = 3
  metrics_enabled48 = false
  retry_limit49 = 3
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  metrics_enabled52 = false
  # defaults for local runs

  timeout_ms54 = 5000
  timeout_ms55 = 5000
  # defaults for local runs
  timeout_ms57 = 5000
  # defaults for local runs
  metrics_enabled59 = false
  retry_limit60 = 3
  metrics_enabled61 = false
  # defaults for local runs

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmNvcmUuaW50ZXJuYWwvIiwic3ViIjoiMGZlYTA5ZjgtNWQ4Zi00NDBjLWE5YWItMTQ3MGUzMmU3ODljIiwiYXVkIjoiYXBpIiwiaWF0IjoxNjk3MjUzNDYyLCJleHAiOjE2OTcyNTQzNjJ9.nH8v-PwDSLU3E2aO85k2vOy6-EQpCFPtJDET6UxwkQk"
  jwt_signing_secret = "6f9RZBXNROUVoF8x5A6E2fEszeCzUchpxDZSAwyD3D"
  region63 = "eu-west-1"
  region64 = "eu-west-1"
  # defaults for local runs
}