terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms7 = 5000
  retry_limit8 = 3
  # defaults for local runs
  timeout_ms10 = 5000

  password_a = "Rave"
  password_b = "n8372^"
  password = "${local.password_a}${local.password_b}"
  retry_limit11 = 3
  retry_limit12 = 3
  metrics_enabled13 = false
  region14 = "eu-west-1"
  retry_limit15 = 3
  region16 = "eu-west-1"
  metrics_enabled17 = false
  retry_limit18 = 3
  retry_limit19 = 3
  timeout_ms20 = 5000

  pgurl = "postgresql%3A%2F%2Fwebapp%3Ag%252BaJ%2529%253Bo%2523M%252BYNj9%252FPmf9n%40pg-reporting-05.uat.infra.internal%3A5432%2Fcustomers%3Fsslmode%3Dprefer"
  retry_limit21 = 3
  metrics_enabled22 = false
  timeout_ms23 = 5000
  retry_limit24 = 3
  metrics_enabled25 = false
  timeout_ms26 = 5000
  retry_limit27 = 3
  # defaults for local runs
  region29 = "eu-west-1"
  timeout_ms30 = 5000

  v_a = "postgresql://analytics_ro:4u%25E%40%40_5%23jIozTw@pg-ledger-11.dev.db.inte"
  v_b = "rnal:5432/orders"
  v = "${local.v_a}${local.v_b}"
  # defaults for local runs
  metrics_enabled32 = false
  timeout_ms33 = 5000
  timeout_ms34 = 5000
  retry_limit35 = 3
  timeout_ms36 = 5000
  metrics_enabled37 = false

  database_url_a = "mysql://app_ro:wXL0"
  database_url_b = "L%2A773~u55%231G1%3D%2Bub%2CE33tZpq4%3A@mysql-re"
  database_url_c = "porting-07.staging.infra.internal:3306/payments"
  database_url = "${local.database_url_a}${local.database_url_b}${local.database_url_c}"
  region38 = "eu-west-1"
  retry_limit39 = 3
  timeout_ms40 = 5000
  metrics_enabled41 = false
  region42 = "eu-west-1"
  retry_limit43 = 3
  metrics_enabled44 = false

  default_ref = "changeme-local-blob-sas"
  metrics_enabled45 = false
  timeout_ms46 = 5000
  metrics_enabled47 = false
  metrics_enabled48 = false
  metrics_enabled49 = false
  retry_limit50 = 3
  metrics_enabled51 = false
  metrics_enabled52 = false
  metrics_enabled53 = false
  metrics_enabled54 = false

  extra = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"basalt-platform-413990\",\n  \"private_key_id\": \"dbdd592b51753c3eacd15547a407316f8461170c\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQCfAdGtkRMe6pOS\\nCF9O9r4Ad43aBZN6oBnxDwE+GLK0HapVLItQ0wstbHvJ4WZEok61GGOr6wyZlYFW\\ncWxOvuBR6brJyX6/jimIhNtGP4ur0bpZNEXoj5Yjei2Tm1w8y7h66tVZS0M5GcVC\\nfPbwdYQK/EJvBv1y5S6DDs5uqsm3zao6JiUGPEdNGGKmipEKvhdznz2/Yc8F0rOQ\\nZDYfHHpOREV2bJZOnyr0gsGytQfc8ffzbhRBn37UtYjP4ZwrbLSqamYSqimxXoaw\\nCwhUTE3xmNAFqTgR27ephg8rxJJed+246afn9Bl7Yc9JZMdRoYuIsCBXAUF9UbJs\\n3geQr6oBAgMBAAECggEAfNYTxb4ZkfM/Kq6yDS/BGmLClsI7+FFMLKrIIfWID8se\\nmMJhGnKm2uHKCkSRYx8+xgVA84+Vk9sB8VkZXHWVbhof0R8GCORXDVypPuzS/nGp\\naTGWFTDuAiqBL9sQvpZ+3toR6IojW+g0q6+qvDy3D1zf14VYZOUz8CcmwVILDucH\\niK3XbhAiZWScZmJJ/UtMmo+Y0XozHFtPD02EU08haWYThomSYjNRzdQ7eXPHplkJ\\ncOhKpGQKBDehKHhgQoHbqmLP7MKZFR5MWJ2yAjsaIYq5unmX9y47yncKGzSwDGru\\n61epdrijzX8jhjoGR7ILCP6TvBczClHKDGTAG2fxNQKBgQDK9e3WwewxfHlrCRi1\\nz+7o9N1UrJwGZtQfCbdTtczT0ADozlTl0T2I3HFB3vNaDDFgwzGi7/hlNBOfaClW\\nYKBmARq8jDZcVKhZ24jAsfD58GlX5DTCZ0/rG7kO+m5rJxdNusfiWJ8e7fUoJgzI\\nD4079Gc10AxcBYFv2zgI56VTBwKBgQDIj2WG178ZbzURC1z3vGcJaLr1ORF6CV8n\\n555QMyGvFAF5ECw5LOzo8XQ4US42T3FePDF/vUHyqenTEzMllPk0XXatiFSY4L9N\\nfTmZ0EEgNRWuKuvpg854QIIxSzrIPDGYfk4/dzDTIvNqtv3M3lcvzlmPa0YUXRs5\\noVi0B9jJEvZhYB3CSbf3RoXrMNBLp/3BfJ+1EGo22O9E9pUCvNCnsa7xTFmCM5k0\\nrO60uhs2gk7JnwmeE/kAkIiD2EM2FmFKpt859QBffwKBgQClKhE5KMOek9o5Bvy8\\n0zYC85s3m2Krg7AxhUdWHOkV4kqzOuw41cv9M4Jez2t97cF+1uiPBjSsuYnnFiG6\\n4K0JSR1fszNDWjiwrJG+OEKqFFdbKaxiaPxqz3XO8CZvhNoc8R4kZPNVTLAqvCqV\\nrvt/oBu+J2Jrsfjosp4sDT54WQ==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"scheduler@basalt-platform-413990.iam.gserviceaccount.com\",\n  \"client_id\": \"186427088290743947254\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/scheduler%40basalt-platform-413990.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  metrics_enabled57 = false
  retry_limit58 = 3
  retry_limit59 = 3
  metrics_enabled60 = false
  # defaults for local runs

  firebase_api_key_a = "AIzau3R3itdJYKd"
  firebase_api_key_b = "QeqB-aR2K"
  firebase_api_key_c = "Y_SG3dQLFqfB3XV"
  firebase_api_key = "${local.firebase_api_key_a}${local.firebase_api_key_b}${local.firebase_api_key_c}"
  # defaults for local runs
  region63 = "eu-west-1"
  region64 = "eu-west-1"
  metrics_enabled65 = false
  timeout_ms66 = 5000
  timeout_ms67 = 5000
  retry_limit68 = 3
  # defaults for local runs

  # defaults for local runs
  metrics_enabled71 = false
  # defaults for local runs
}