terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  retry_limit3 = 3
  metrics_enabled4 = false
  metrics_enabled5 = false
  # defaults for local runs
  region7 = "eu-west-1"
  metrics_enabled8 = false
  timeout_ms9 = 5000

  region10 = "eu-west-1"
  timeout_ms11 = 5000
  timeout_ms12 = 5000
  metrics_enabled13 = false
  metrics_enabled14 = false
  timeout_ms15 = 5000
  timeout_ms16 = 5000
  retry_limit17 = 3

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucG9ydGFsLmludGVybmFsIiwic3ViIjoiMzU4MDI4MzkiLCJhdWQiOiJhcGkiLCJpYXQiOjE3MTg1NDEzNjksImV4cCI6MTcxODU0MTY2OSwic2NvcGUiOiJwcm9maWxlIn0.e3Hxzdwh3X5i3exKnV1lUn938eH3KSTp2bw1dz8D5eU"
  jwt_signing_secret = "iJFqPw6N8GQ~c#^pKDaWkNKk=2UEZaX$!N$ZAwCTn46BeXIVx=I@jGc*"
  region18 = "eu-west-1"
  metrics_enabled19 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit22 = 3
  retry_limit23 = 3
  region24 = "eu-west-1"
  timeout_ms25 = 5000
  metrics_enabled26 = false
  retry_limit27 = 3

  mongo_uri_a = "mongodb+srv://etl_loader:0eygHIzRfxvs9wglZvSwobFU5mXAhx@shared.llmal.mongodb.net/billing?retryWrites=true&w=majority&appNa"
  mongo_uri_b = "me=Shared"
  mongo_uri = "${local.mongo_uri_a}${local.mongo_uri_b}"
  retry_limit28 = 3
  region29 = "eu-west-1"
  metrics_enabled30 = false
  region31 = "eu-west-1"
  region32 = "eu-west-1"
  metrics_enabled33 = false
  retry_limit34 = 3
  region35 = "eu-west-1"

  integration_key_a = "3qNpg95n115EWhOhEjn_j0qxm9-JozLVENqAD9S"
  integration_key_b = "WS8s"
  integration_key = "${local.integration_key_a}${local.integration_key_b}"
  # defaults for local runs
  retry_limit37 = 3
  metrics_enabled38 = false
  retry_limit39 = 3
  # defaults for local runs
  region41 = "eu-west-1"
  # defaults for local runs

  claude_api_key = "sk-ant-api03-NtsTyTTB56Qra87Lg7RZtNI5ZlHa7VCpBDgZL2tITvGKX2X60mlQpnekZ0cc9W2aFUZjgnS9zhxhmf3-w8FefCNqJaU25AA"
  timeout_ms43 = 5000
  retry_limit44 = 3
  region45 = "eu-west-1"
  metrics_enabled46 = false
  timeout_ms47 = 5000
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  timeout_ms50 = 5000

  es256_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIPGytx+vaz5ToJeZc/41oss4wRTyCflrO8LesBn5mDlIoAoGCCqGSM49\nAwEHoUQDQgAEO6Xitamd4nhClxAkI9zo4JVgV2uELnT2V4XN9Iz0wnyNasde0qrX\nxQGs3IO2JX9m8c5QolVNnsx6PQrrkRHNMQ==\n-----END EC PRIVATE KEY-----"
  region51 = "eu-west-1"
  region52 = "eu-west-1"
  retry_limit53 = 3
  metrics_enabled54 = false
  metrics_enabled55 = false
  metrics_enabled56 = false
  retry_limit57 = 3
  timeout_ms58 = 5000
  # defaults for local runs
  region60 = "eu-west-1"

  redis_password_a = "^Ceda"
  redis_password_b = "r2017*"
  redis_password = "${local.redis_password_a}${local.redis_password_b}"
  # defaults for local runs
  # defaults for local runs
  retry_limit63 = 3
  retry_limit64 = 3
  metrics_enabled65 = false
  metrics_enabled66 = false
  region67 = "eu-west-1"

  id_ed25519_b64 = "LS0tLS1CRUdJTiBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0KYjNCbGJuTnphQzFyWlhrdGRqRUFBQUFBQkc1dmJtVUFBQUFFYm05dVpRQUFBQUFBQUFBQkFBQUFNd0FBQUF0emMyZ3RaVwpReU5UVXhPUUFBQUNCRW1Zak92Vis4VjFQZ3ZpVHhUOENJdVEvYTdhSUprdkd6bVhHT3NOWThQd0FBQUpqaTByemg0dEs4CjRRQUFBQXR6YzJndFpXUXlOVFV4T1FBQUFDQkVtWWpPdlYrOFYxUGd2aVR4VDhDSXVRL2E3YUlKa3ZHem1YR09zTlk4UHcKQUFBRUFQdXpEV1VtMEg1V1Z3bFgxcGE5Q2hrcDJLQXErMW5NTVBENmtEcnZWb2FrU1ppTTY5WDd4WFUrQytKUEZQd0lpNQpEOXJ0b2dtUzhiT1pjWTZ3MWp3L0FBQUFFM05oYlVCcGNDMHhNQzB4TkMweU1ESXROemtCQWc9PQotLS0tLUVORCBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0="
  timeout_ms68 = 5000
  # defaults for local runs
  region70 = "eu-west-1"
}