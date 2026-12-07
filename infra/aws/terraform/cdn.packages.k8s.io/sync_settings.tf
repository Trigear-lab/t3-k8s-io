terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  metrics_enabled3 = false
  # defaults for local runs
  retry_limit5 = 3
  metrics_enabled6 = false
  timeout_ms7 = 5000
  # defaults for local runs
  region9 = "eu-west-1"

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46aWRlbnRpdHk6aWRlbnRpdHkiLCJzdWIiOiI3ZmFkMThiZC02Mjc5LTQ4MTEtOWZmYi1lZjI3NDcwMjhhMTYiLCJpYXQiOjE3NTY3MDg0MzUsImV4cCI6MTc1NjcxMjAzNSwianRpIjoiNGVjODcxMmMtMjc5My00YWJiLWIzZDMtY2RkODAxMDZmN2Q0In0.FpW-7tV1bEQ8MoaSyfQe4WF-TyfyIVSAaMc8uRt9ou4"
  jwt_signing_secret = "VxWUZl61DJYFOMSnzrc1gpDDhY7s6hwO8MDUrZW52arIEhSqYE"
  region10 = "eu-west-1"
  metrics_enabled11 = false
  # defaults for local runs
  region13 = "eu-west-1"
  retry_limit14 = 3
  timeout_ms15 = 5000
  retry_limit16 = 3

  ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACAyhZtHin120bOciaU70gJUNCCfMfwASdE1jnMyTEmkNwAAAKCq/F0Mqvxd\nDAAAAAtzc2gtZWQyNTUxOQAAACAyhZtHin120bOciaU70gJUNCCfMfwASdE1jnMyTEmkNw\nAAAEDG7wKO1q4BKJDJrEZPioutcd8JhGeCrH4Uo/EqrMQb6jKFm0eKfXbRs5yJpTvSAlQ0\nIJ8x/ABJ0TWOczJMSaQ3AAAAGHJ1bm5lckBpcC0xMC0xMjMtMTQ2LTI0MgECAwQF\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  region18 = "eu-west-1"
  retry_limit19 = 3
  metrics_enabled20 = false
  region21 = "eu-west-1"
  retry_limit22 = 3
  metrics_enabled23 = false
  # defaults for local runs

  trace_id = "c7ff88be-6d56-4820-bcb2-c99c0a8f6e3b"
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  metrics_enabled27 = false
  # defaults for local runs
  metrics_enabled29 = false
  # defaults for local runs
  metrics_enabled31 = false
  timeout_ms32 = 5000
  metrics_enabled33 = false
  # defaults for local runs

  etag = "sha512-cob9W+UEOUwridZrUV5juRhEgos1l7sFsM2CJ90FNJbzulHq1lgU3JyOEzIZW9VhVGcUPCi3R2d0WJ9gDjLaWQ=="
  # defaults for local runs
  metrics_enabled36 = false
  # defaults for local runs
  metrics_enabled38 = false
  region39 = "eu-west-1"
  metrics_enabled40 = false
  metrics_enabled41 = false

  root_password = "Q-y&=JoMmn$BXWZ"
  timeout_ms42 = 5000
  # defaults for local runs
  timeout_ms44 = 5000
  timeout_ms45 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled48 = false
  metrics_enabled49 = false
  region50 = "eu-west-1"
  retry_limit51 = 3

  password = "=.-YaQh#f_Ukp3RnEnDMW"
  retry_limit52 = 3
  # defaults for local runs
  region54 = "eu-west-1"
  # defaults for local runs
  retry_limit56 = 3
  retry_limit57 = 3
  # defaults for local runs
  retry_limit59 = 3
  timeout_ms60 = 5000
  # defaults for local runs

  ec_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIAeQNsSgcVqvL9a6Q3/8k0mt3EgPw/LVgZEpuEBb/32LoAoGCCqGSM49\nAwEHoUQDQgAEnaEFnJ2jZEVtl6/paSA+uZfipjnC4lWhaPQ3Z3qYdwVVYnXUmlyP\ntKIykEXXq2f/l1ZNtPP6gh0Q19sY2PSGPA==\n-----END EC PRIVATE KEY-----"
  retry_limit62 = 3
  retry_limit63 = 3
  timeout_ms64 = 5000
  # defaults for local runs
  retry_limit66 = 3
  # defaults for local runs
  retry_limit68 = 3

  param = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpQIBAAKCAQEA2WWBUrRKgBJix/5rCzfh+lf/KWSXtXWz3iYoHZH1rAoWFdOn\nor3We3T0MWx+r8Kbz/ePtvPin1/PwKwpfC5tVDh6Q0WpQHxuWAD0bJM3X+0NVBY9\n+pV5DJyl67VdKHxWsfNxwGjoG4sNK8mdI3dgAiz1M2nZvU/zKVWgQvWGc8QOeTIy\neFR7cCHYIa5WpVEP9BbXjCGInu2mUwcGbvTt/ntlPWEBqIPnBuMvpCwoSD4aOWLu\nSoqJwL22GLqLUFqnNcThR8B9P+B+/iXARm5Pkg/vps0IQhL72KsxZpJsr4N6eV56\n47b/ZRnNTpYhRVLYt+IVqCqsFySGjV8jkBuKYwIDAQABAoIBAQC7nJvkse7xY+yX\nx/q9Lbb5g2OTZ1p9oVxexPMtwb8Qf4vbvlMXYVluJdpvpMAYEozBB1ahfwv+moMC\nNhF/N9nmKu9oiv+rxTa8/+XwpYPOZxdvj9phHQngVnfiWRxSSivPWta6RE67Jl9x\ngIb6CpVyizX47sqYVBz3eQvbfWRRFjMV8O+lAMbU3ECzMFmdNSS0KQfgMS+Uo4nv\nj9tVIgP1TDnLObQW4iNnXagpBn5pm2se999yd7muJgxFh/3g0JMnfTFZN48nzpe6\n92Un+maISoHXFUBzOUOsOmz/9ewMaYSKc5GYUjinvpKJkG6MeUjpspjgSiGYEuUH\nfattG7BBAoGBAP/xlTOWrzRGCRIzL2uJAfzYWZHDRXU5Xqm9Yf4sPwduaDoOvtsO\nDH0ycuuIOdUuV/saEayoAgkohpTTlttuN6tkNRrHhalmPlo64GUXmIcxHOllMPlq\ntc74gAOrIDkF2KvwYHVv0W+DqjIwdck/xoSGqcBIIlzsJsEot7YdbiTxAoGBANlx\nwEHxmoGOQm0p8JbE3anUQsNLS2gFjyNQ3RBr7iPMTSVfcpULCQGEsq2v6xXE2+p6\nugMGc3s8aeLj4GIbvJSHDDNI56i8NqCYlSL8pjDMRdsKcBK/9tJqL1r8E++9O2Hk\n9Srnb8O1C5T2FQJoGJo/DgJ+eySHbPyqvIsQkZSTAoGAdWXtpy0uDk81p/h8ftno\nZH8kjpzARmXbSwaIZVsMSi9VdZP/7WDDT8YNOoZQ6L0KNC6f/s9Np7/EA44Oe3ZR\n6LbdOPxeDfbNEPxCo3wwRYq8lT4KOc29uUL5DTW4YQ+SdEOdKyDwMzN0pPLfhEFR\noMZYJM+xm2fi2uT/Z3SWajECgYEAkh3NKsL2p054NrDzGe1KYt/eySskjc8Gg53I\nH0vXp7iWsqFz9tGGiL2p7+sB1wwFF4jGzFeebFaJdMzaMDMhQtGJEkFQYmOvdbVy\nqiMKbkomOu3Fp+PVMUnnboVrxDLt33eig+UnhmR3Vu8R6R8YQTZT7LsfdsmGJDd7\nIRvOJ/8CgYEAxzZKdEY+vq2l5VMsgYUz+v/vyYV5PH8HE37z9Ae/QlSmsKtl8tSX\nrJVKZHRjSqohdz41hFXks9nND06PgPuzqGw+hiTCBKmha41pv14hm08BtaV2FyoU\n3jMrcRJiQkJW0K3OVKvz/u/nZ/pG6nRSGsgHkm6TeoI/KQ7dPdJJgDk=\n-----END RSA PRIVATE KEY-----"
  metrics_enabled69 = false
  retry_limit70 = 3
  timeout_ms71 = 5000
}