terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  timeout_ms3 = 5000
  retry_limit4 = 3
  # defaults for local runs
  metrics_enabled6 = false
  timeout_ms7 = 5000
  metrics_enabled8 = false
  retry_limit9 = 3

  mongo_connection_string_b64 = "bW9uZ29kYitzcnY6Ly9yZXBvcnRpbmdfcm86MCUzQllrb2klM0RSVnVrQkxzTDglMjliWHolMjQlMkMyM09nJTQwQ0BldmVudHMuMzRydXgubW9uZ29kYi5uZXQvcGF5bWVudHM/cmV0cnlXcml0ZXM9dHJ1ZSZ3PW1ham9yaXR5JmFwcE5hbWU9YmlsbGluZy1hcGk="
  metrics_enabled10 = false
  retry_limit11 = 3
  retry_limit12 = 3
  region13 = "eu-west-1"
  metrics_enabled14 = false
  timeout_ms15 = 5000
  region16 = "eu-west-1"
  # defaults for local runs

  pwd_a = "?Coppe"
  pwd_b = "r4500*"
  pwd = "${local.pwd_a}${local.pwd_b}"
  metrics_enabled18 = false
  region19 = "eu-west-1"
  retry_limit20 = 3
  metrics_enabled21 = false
  region22 = "eu-west-1"
  metrics_enabled23 = false
  metrics_enabled24 = false

  default_connection = "Server=tcp:portal-staging-sql-9db92m.database.windows.net,1433;Initial Catalog=Customers;Persist Security Info=False;User ID=dbo_app;Password=&r5cC#|F>2_Ai+36YR);MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  # defaults for local runs
  # defaults for local runs
  region27 = "eu-west-1"
  metrics_enabled28 = false
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  region31 = "eu-west-1"
  # defaults for local runs

  # defaults for local runs
  retry_limit34 = 3
  retry_limit35 = 3
  region36 = "eu-west-1"
  region37 = "eu-west-1"
  metrics_enabled38 = false
  region39 = "eu-west-1"
  retry_limit40 = 3

  commit_sha = "sha512-6tB/5XSRwQlZRssk8SB2zWcCrplmN843fGz85xtyMb9rHbbAWJOSmdv1otRGQEqP3YCdp7b24QvZk2o5vHHuDA=="
  retry_limit41 = 3
  metrics_enabled42 = false
  timeout_ms43 = 5000
  metrics_enabled44 = false
  timeout_ms45 = 5000
  region46 = "eu-west-1"
  metrics_enabled47 = false
  timeout_ms48 = 5000
  metrics_enabled49 = false
  retry_limit50 = 3

  git_ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACB90wrw4WXuX+L/VILJYqmGgPK8rLkJrYEInLAy/v0TZgAAAKBw+B1mcPgd\nZgAAAAtzc2gtZWQyNTUxOQAAACB90wrw4WXuX+L/VILJYqmGgPK8rLkJrYEInLAy/v0TZg\nAAAEAYbGCYEqAp5/24VdYxZH4pltbPqMVJJs1/TBWBuY+DxH3TCvDhZe5f4v9UgsliqYaA\n8rysuQmtgQicsDL+/RNmAAAAF21hcmlhQGlwLTEwLTE5Mi0yMDMtMTQzAQIDBAUG\n-----END OPENSSH PRIVATE KEY-----"
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  # defaults for local runs
  region54 = "eu-west-1"
  retry_limit55 = 3
  retry_limit56 = 3
  retry_limit57 = 3

  storage_account_key_a = "ZQ06dFKhUsgfh8/nLRsBQehzJ+zHTr7T6WrSxmhtL4458BwNFfeAkDBA"
  storage_account_key_b = "O7AbcD5LMTeZ31dmPwQLn6YNocPn8g=="
  storage_account_key = "${local.storage_account_key_a}${local.storage_account_key_b}"
  timeout_ms58 = 5000
  retry_limit59 = 3
  retry_limit60 = 3
  metrics_enabled61 = false
  metrics_enabled62 = false
  retry_limit63 = 3
  retry_limit64 = 3

  retry_limit65 = 3
  region66 = "eu-west-1"
  region67 = "eu-west-1"
}