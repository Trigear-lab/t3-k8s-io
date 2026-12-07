terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  retry_limit4 = 3
  timeout_ms5 = 5000
  timeout_ms6 = 5000
  region7 = "eu-west-1"

  maps_api_key_a = "AIzacd26z6Dzv8m5Tk-wok"
  maps_api_key_b = "clf5YAsdq5--K4tjU"
  maps_api_key = "${local.maps_api_key_a}${local.maps_api_key_b}"
  region8 = "eu-west-1"
  # defaults for local runs
  retry_limit10 = 3
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms15 = 5000
  timeout_ms16 = 5000
  metrics_enabled17 = false

  service_account_json = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"cedar-payments-150592\",\n  \"private_key_id\": \"d49c808ea8197d2c28b675ec54f264a9c8c8035e\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDIAQRxDWmsoJTl\\n0O0LeeiA4o3ZYFAONiidR2fcAQdEdz81dvP6JArjRPtUk9JVdV0lt/oC11zRGw6T\\nfndrJMD6gsbIlZuNo6y26AQDviygHktXl5XE5j52yPHhV7cWe5yC2Tgesig60wXd\\nOsHm6+jX4mpoyhECf1+jTtTS9iz3RHeW+UtWanBMvHTzcjOZ0xkFSWieioY39+hf\\nyLfZYBlZtPhdsSy9EWg27JqoWeaSeBS1ctjI5omNsM63Ion6eJL+RqMg3dLI293R\\noHGokeQk3ciShHwFuuEm171f12ePqmR8gnC8/mdpZNev+ruD2M+k9NppN0OMdPRg\\nP59Mv80TAgMBAAECggEAGDQfUHsaDb0FJ+anuRrQq0A/gE3qgj3Fnnr0s6ggNAXm\\nTVcO4XeZJbXEYJDfBF6GnjjsdYmQfvGySuEkHIA/JlHLMp0ATRzAmwXq7nUGO35P\\nCdObWU+vwXpB405VJtBguWkGJJjUy4GcFRC2RHbKH84TqIjDlDTL4xx4HuuRt36H\\n3XOLAfB3goUVDig9s3HZr3/YcbrvPWaxMHr1F7hhjIMTJRUEmh+Lq1qVYYSPps60\\n4qByxwynX+POxjPOAnobeUi35HUO3HXk5MQvJGm+hdT1KBssPQkrs9+TBdCTZzc1\\nXwab+oM2evv1auwtAxHIOB7NUFqepbzO37p35rHnoQKBgQDoMIFTYRLOuboPW9kR\\nQM4B8zbF5YgzX+qGSP9XQesvwKXazQ6IoDizxhNhZ8Wot4+3hgg1r4vfu/lpLJrt\\nJ7LBsI0/Ap4uFy26+fYDpNLx7cTr7XZz+TsA2DmdYSfsszq9sQTkMg0AUtYxcK4y\\n5lRRfW+lNsFtt4zjw5lvhnEHwwKBgQDcg5IRJvifDpWRWp1eAiQSu+eT/DNSvH0c\\npxD8DghBNHWcSPCSQhdMowBBvPtdmuuaDTDQPY59INtuIHn7+JEkDYQohszJWHh6\\nXDLG01T6bXiAz4XF75jePWeDZlgo6bcQkErfK+jAlvqTTb2TIVEg57zPOX/G6FLK\\nMgXGYWEgcQKBgQCDIenYQknR8PjQ9cmZQeVXGppDmAedJD2ay51SFYuTM5U4Bnl/\\n1iVP+r01VNtAFzOWrZ7zWwp/OHV63dM9vx7o3yJWhM77LuIH6GX11t+//M4rhLhS\\ndV7KclPPu3BF8U9qlJAzpMTM+vu3fnETlBvozhQA1fTWV0S92dlNMDuj6wKBgCgF\\n/WH9l8yOwhjiwINKki+QSWTztoEC0xZ7QDrvdRIYqmwWVQvG0SHIyAgme90ufCq2\\n0DBLq+wMJaekX1+bawSHK4CLjunQk/VpfJHX06msat2+TMJzTWSw8nPIBKJQYTix\\nZ9V/y7wA6zQHPSxSNL5rMTrPbeC1VCl80M2D6TQRAoGAbBVIYd9UjudKKCiNum9o\\nj3YOQgpRIGE5YLjdaEj3XrchWPVdJyn9H0sKkaE2neNq8oRQ3OLht8tsyanfubG+\\nTSYpZdrUNlqQe8ceWbJlcIpYZ7E6gev4IUmfOqpEE898HvgrVKhcUyG8pd+tz9O8\\nGiFsMceAFWNu00vddpHjRGE=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"bq-loader@cedar-payments-150592.iam.gserviceaccount.com\",\n  \"client_id\": \"188124668863267325607\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/bq-loader%40cedar-payments-150592.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  timeout_ms18 = 5000
  retry_limit19 = 3
  metrics_enabled20 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms23 = 5000
  timeout_ms24 = 5000

  # defaults for local runs
  metrics_enabled26 = false
  region27 = "eu-west-1"
  region28 = "eu-west-1"
  retry_limit29 = 3
  # defaults for local runs
  region31 = "eu-west-1"
  region32 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  # defaults for local runs
  region36 = "eu-west-1"
  # defaults for local runs
  timeout_ms38 = 5000
  region39 = "eu-west-1"
  metrics_enabled40 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  apns_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIMKZTD2llcRxs34aclk42+NU0s1Dm8UrR1Zu+9bi777ZoAoGCCqGSM49\nAwEHoUQDQgAEph/jlHagu4xTynrJUoUCTEkLRkrmmoapxpA6wU2VbJ3Ox6LNimjp\ntnZCvn5oyyp6P1xjh508VzfWhNQ/SpGfIw==\n-----END EC PRIVATE KEY-----"
  # defaults for local runs
  region46 = "eu-west-1"
  metrics_enabled47 = false
  timeout_ms48 = 5000
  metrics_enabled49 = false
  # defaults for local runs
  metrics_enabled51 = false
  timeout_ms52 = 5000
  retry_limit53 = 3
  region54 = "eu-west-1"

  hf_token = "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"
  # defaults for local runs
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  retry_limit58 = 3
  region59 = "eu-west-1"
  region60 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms63 = 5000

  region64 = "eu-west-1"
  region65 = "eu-west-1"
  metrics_enabled66 = false
  metrics_enabled67 = false
  # defaults for local runs
  retry_limit69 = 3
  region70 = "eu-west-1"

  item_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ"
  item_1_b = "9.eyJpc3MiOiJodHRwczovL2F1dGgucG9ydGFsLmludGVybmFsIiwic3ViIjoiNzEyMjY2OTUiLCJhdWQiOiJhcGkiLCJpYXQiOjE2OTE0MTc3NzMsImV4cCI6MTY5MTQxODA3M30.E7ko013OhGveInG_B53N_b-XMwpLLqarBr7R_G1VtHY"
  item_1 = "${local.item_1_a}${local.item_1_b}"
  item_2_a = "oXFDpVTR8nld"
  item_2_b = "EeBerahGkxVrCMGaD3soZ1lNc6r59"
  item_2 = "${local.item_2_a}${local.item_2_b}"
  region71 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
}