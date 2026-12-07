terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  retry_limit3 = 3
  metrics_enabled4 = false
  retry_limit5 = 3
  metrics_enabled6 = false
  # defaults for local runs
  timeout_ms8 = 5000

  tmp = "mongodb+srv://svc_orders:Jn5VRTFVz9Y3xNCEkl2ttH@cluster0.3slsj.mongodb.net/analytics?retryWrites=true&w=majority"
  region9 = "eu-west-1"
  retry_limit10 = 3
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  # defaults for local runs
  region14 = "eu-west-1"
  # defaults for local runs

  slack_incoming_webhook_b64 = "aHR0cHM6Ly9ob29rcy5zbGFjay5jb20vc2VydmljZXMvVFk4N1MzRkxYVkUvQldBMzc5RVlOL1FKb1BpeUh2N0Q0bEJWQ1hPRVMzcGtrZg=="
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  timeout_ms18 = 5000
  metrics_enabled19 = false
  timeout_ms20 = 5000
  retry_limit21 = 3
  # defaults for local runs
  timeout_ms23 = 5000
  # defaults for local runs

  github_pat = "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"
  metrics_enabled25 = false
  timeout_ms26 = 5000
  # defaults for local runs
  retry_limit28 = 3
  timeout_ms29 = 5000
  metrics_enabled30 = false
  region31 = "eu-west-1"
  timeout_ms32 = 5000

  private_key = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDL+VLYl4sr1dou\nJ4cR8erATTmZcvZglUg9lHRFLHZUXv30Jr+uCORh2b8yjo0QZkI6IVFSwysuLXfA\nTHyGx98Frm4GhKblLPRFAEcH2M3W1nJGhfNzjtrI/WJH0g1hMO83501KCVNKhFvw\n3PNgio1vVWvJuV7EczpKf+c1a6XWU02YyKnZzGWm1IH6R1oibjHwna+DIxREGnK6\njzz3+2p7yRMHZFygNVm+RwWcdkBcnVPbgM7gl3B9Zcb7nNToqSEFKy8epq34TyTx\nQFgCr/RBIMPe6sGCRlKodPqAIZFpgdrIvsnaeWpuVVCIykUZbSKTa6hxcgR+hD8i\n4a8nRj0XAgMBAAECggEBALZORhSeBd6NCa981sVcMlPj8dpLnRef9WxMlksJPU2V\nhWdFhsZ23iDy7Ge0bzI8I28vPi85jwt7ye9OrXINjDDYwTAEOeLVdhGB+PpzdS5S\nhtqveHNNOBCyH7hPbnPyt6yAiFzmztHoUQCLit87lsPuViN7Ec+FqZDSloTxjMxs\nGK9hgGvR1kZGVmIadkLl7AerC0U94J9D9350az3Z8RRBLh53pV1aqER61kkHyZBD\n4qauYd5oarwHB1H3Zh1+ogCtkOG0tT89jLufmmU2xEfIntuxyAKDWjM0CWQ+a9Pv\nFi7UU9VqwuWo0Qv/01lS+KSWQ/UMRltXJF3eAcTcRoECgYEA9AbwTT9Qa6liGMKx\nZVVRGg2a5xNU7JdS5gIeQxovllkxOSkz1dR4J/48w00T0EiUHQTvpmGdsL+cOGFy\ngg7YYb+9SoGAlQ1NFuE1KwVgc9Vs3IqEk8lHbpRKyL52FMosO9WFVrqyBhVGTEPp\nYHKvuOjP37nMxBU25SF+A5YC6kECgYEA1ftNvXyMwjoNyXLPhJ93u5I7Mnr/Vh+k\nOEta2YYVpElStojFFFMa+Rqc9qUSUNr9n8VChJvc9KuM6BVIVdPdK5MIe5BtnadT\n8KlrVsj5ON10CiJ7M6toA9Ylmk9X/ACfEyXksvkvYIj10ECpWyxerb9CZrrsHw2i\nQyOc4ZQGYVcCgYEA7w1xEKtqk91d7NWlRJicl4ImciHc+tyO6CXBEYkwfv+nGdEE\nJ4A5qSwEyGnUdCD1f6wbPIm6GbDLT+weacwzKybTP463sMxT7Yr3M8rTnwW/3BiS\nIdh28puw2xDBykH3rTHRqpG/3fevYvzQPZx8Cg9/vDJepuQFX9c8hDTLbEECgYBP\nvuAyBgDPQaNxt//uhR+yH8VAAua1ygUBldO9zWKzX0AcFsybznz26RwmL06sI3Dx\n4inwEcY+yNAyjfvvQI3kd19p7WFsp7d4sSr3pN58esuMG12e2/pfs6c/4uH/YJvo\nHu8kZAlsCJ7ThcWX3OlMB0NP1cm5qPMX4mXNC8V08QKBgFD8f2JFrYtumuyf20XZ\nD4VUot7YjDyH/pejB0q5HSGKPrZ7ev7VAazZJ6ZyaYrmHBfhtsmMGXGhz/wJMBNE\nMBHzlwJD10t92JseMqNLtpcfMMDZvnJlrhWxD4VjXWEJEZXwP2ndcUnlN68s08j+\nLGzTJTpYu8FjaLekgPRQv75I\n-----END PRIVATE KEY-----"
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  metrics_enabled35 = false
  metrics_enabled36 = false
  timeout_ms37 = 5000
  retry_limit38 = 3
  retry_limit39 = 3
  retry_limit40 = 3

  retry_limit41 = 3
  metrics_enabled42 = false
  region43 = "eu-west-1"
  # defaults for local runs
  metrics_enabled45 = false
  region46 = "eu-west-1"
  # defaults for local runs

  metrics_enabled48 = false
  retry_limit49 = 3
  # defaults for local runs
  region51 = "eu-west-1"
  retry_limit52 = 3
  retry_limit53 = 3
  timeout_ms54 = 5000
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  retry_limit57 = 3

  region58 = "eu-west-1"
  # defaults for local runs
  retry_limit60 = 3
  timeout_ms61 = 5000
  metrics_enabled62 = false
  # defaults for local runs
  region64 = "eu-west-1"
  metrics_enabled65 = false
  metrics_enabled66 = false

  # defaults for local runs
  timeout_ms68 = 5000
  timeout_ms69 = 5000
}