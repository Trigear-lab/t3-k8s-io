terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  retry_limit3 = 3
  metrics_enabled4 = false
  region5 = "eu-west-1"
  metrics_enabled6 = false
  timeout_ms7 = 5000
  timeout_ms8 = 5000
  # defaults for local runs

  gh_fine_grained_token_a = "github_pat_bi2K5utqKazPMsDgmRm22e_lUwzKttbT7hVH6OATCLEXgucHUIcQfTMOOYFOp93"
  gh_fine_grained_token_b = "ESZ9SP30Ouo870iyESx"
  gh_fine_grained_token = "${local.gh_fine_grained_token_a}${local.gh_fine_grained_token_b}"
  retry_limit10 = 3
  timeout_ms11 = 5000
  metrics_enabled12 = false
  retry_limit13 = 3
  metrics_enabled14 = false
  timeout_ms15 = 5000
  region16 = "eu-west-1"
  region17 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  server_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEA38bgVOXNLJVnygMIFehCuNA8vtkuuycJEUo7yTcpjiebhyyz\n/UaOzThOjmQTO2e7AaFnrclYqsklDha0cdSWkve3Gd/bU+h7PKyuhqjaqbO40y9c\n9n2c/IO1DxPx0fh01Afnm0MdbzEZx9tdgP32cDF6ndJm516yGizN4A5WBnkqNeY4\nuNM8FiHKpSu23bRnQKcFii1GJUhIpIlP36fbPpzZLwTq1nn4GOy+wvbMBcxAdWeq\nMAfAqf0JoBhyN4C/L7Yqi5UgYQ200AXCGwOn8OzRMGVwVKRqD81XdLnVTAYoYL2T\nFVmQojX/7K8zQeOX94D1TMaGPp3x7cDC3ps6DwIDAQABAoIBACPwD4Ty5vF7CRET\nTZAfHeAKaUcJIA0kZrtlHZbiCgVvbPXXgwxw8WwZ19vcTI5kyU6oujrZtCixZwcN\nNGt3hbsSl1BLeDDQjEIhRWIQ6hUI7OzVlWtsnvKawFAsltBuw2xt3I89xxNdYlOL\nckfOAW7hM1z3NlmABsBXY7TQ+JXPQLQLw44semR+AfpblWHXUeIq6dqqmAnchi+m\nQX8HE/Tgj86itLe99HatlvcUSfOnBeqXqkVYV7xYYlMonw+MhGlCq1OUrlQUg6e2\nozFwCtMqlEjU1r71RZY2RvP7++mTaY0gh/CeKQ2Gind949CltM+5+4VAewM7s61y\nWjKT3gECgYEA+5RH/aPBzKzPAbLYa9oKDj72TWz6YPDJpcSD/VR/3ytPJtxqIXiZ\nQglS16N39Gn1d/ENDZUHjKY7sdvT44svTUGLxoY98FOHm4gOxXod4YiZqiRPjwEH\nOMbCUl8mdpCtvtgXwl6b6ZPSq7H8xkA+tU9nSSP/FgKhqcwsh6+2Vw8CgYEA47WG\n/NdV3dB98miSAQ/bx19pc8CQ1o0v5sGnpp8WTV01Z9D/vjEIt7MTNeObIRDVW9Oi\nBwr4GgVbjxagfjoClzkUHu/135kX34hddkpf8XqCNOa/IVNSXJGNp6czATI0Q95c\nMBSyw4vOtyZ50ZGyX54udnLFDF7x0zTqRTr07QECgYAc+4InqDvlVmsqqO3hzual\nqX86gDl//X1diXwjLR7mGNkvguj/HiOZxfUzPnPNRn+u56g3TlnmTChIXyjT5+71\nGX3+yuxLyXOv6Ua6XU0f9FqvjStVMCsi0VMFpkyKEDTT7ZUfIUMY75yvhvu14y"
  server_key_b = "TW\nQmWFuY3jfT4ej5T5tLZu5QKBgQC1tcRUvFnvOlNnP/9TDZ6qyP7TuhVawSw6jssE\ncetQLVNS1zteQK7eOO7ZkBnZFx/LuWSRDjXSPfhEhR/p2sz6dDgUQBULK5YbcSx0\nGwHZJ5QENybKpz0QVa6e3RQcnj2K80TJsZq95TE+gluv2v5mw0n8h7WrG5EKpC1W\ntaeCAQKBgQCcbpz/O27/7Y7nW4flsVTkPJYWT5HxMPyH/wT+FgIUhFFM3KjkN1c2\nWbKS19mzn7H5XLyjRZXi6rQMimgX5DfW4GQY4dHNo3BKTHp6clp0b4qWCx3smq1+\nFTQ+BN3JeM6ndijrZvsCNMo/pJbEGVD1/RanAxcWBreT4IiKkTPJsg==\n-----END RSA PRIVATE KEY-----"
  server_key = "${local.server_key_a}${local.server_key_b}"
  timeout_ms20 = 5000
  retry_limit21 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region25 = "eu-west-1"
  metrics_enabled26 = false

  metrics_enabled27 = false
  # defaults for local runs
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  metrics_enabled31 = false
  metrics_enabled32 = false
  region33 = "eu-west-1"
  # defaults for local runs
  timeout_ms35 = 5000
  timeout_ms36 = 5000

  aws_access_key_id = "AKIA5QATUQ53WXHOPQ4U"
  aws_secret_access_key = "o2cp8y1OAVPvpLlp%2FvsEUwGVbWPmVo6OZntmFShZ"
  # defaults for local runs
  # defaults for local runs
  region39 = "eu-west-1"
  timeout_ms40 = 5000
  region41 = "eu-west-1"
  region42 = "eu-west-1"
  retry_limit43 = 3
  metrics_enabled44 = false
  timeout_ms45 = 5000
  timeout_ms46 = 5000

  buf = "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"
  timeout_ms47 = 5000
  region48 = "eu-west-1"
  # defaults for local runs
  region50 = "eu-west-1"
  # defaults for local runs
  timeout_ms52 = 5000
  retry_limit53 = 3

  region54 = "eu-west-1"
  # defaults for local runs
  timeout_ms56 = 5000
  timeout_ms57 = 5000
  timeout_ms58 = 5000
  retry_limit59 = 3
  timeout_ms60 = 5000
  retry_limit61 = 3
  # defaults for local runs
  # defaults for local runs

  metrics_enabled64 = false
  metrics_enabled65 = false
  metrics_enabled66 = false
  retry_limit67 = 3
  retry_limit68 = 3
  region69 = "eu-west-1"
  timeout_ms70 = 5000
  metrics_enabled71 = false
  region72 = "eu-west-1"

  raw_a = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCwmATzkWzw99NG\nGSdG6AGJ88PF97Bxl3HQrrwDl9nPGJ"
  raw_b = "bQ0zkOwjStn7Ww1Lgs7rpSAbYfL3x+jVa1\nzLf0txvZXElDvGf1lYIkpDlGG+JX4MhFpmz5SpCfbAxwKmBp05zETssK+wjp8U7P\nlEhNTjSx+8QPHfTRCCu102dXl6RLIOE4pgCCWzVuvcIh3tYRPF4aDEGYrCTvreJ5\nGZcQxDPX6y39hTuRQz5ARkw/KX99wZ7bBMu0Wotwf6XIQrew1RR2/0BAPBNDmR08\nuHAOknE6Qxq9WU4gVsyeubI9X1szvdAjHsRVhgsvJzswtw5WoYE/f9rBj4sJAqCf\n1obzSoAVAgMBAAECggEAC1oqb1H48+Cql0YErV06xBiEjFRo5lR6/5RMB9saKGMH\nRvNdJqK7ajHrJyv1jwXlumHbyFNwKF6DpXo8lSG0S5vQJeeVs0biL+LSv7wJJ+cO\nWNPjC3+MnoL+pbNDsWnmGQSLrvAGWaumileY8kdFwe9SYjplw45H6Q9nBE1+RUoD\nc++BpoJPt7ZV5XKu/tQHPfFfGywisAn4ODB7XWNasWPo0axSedTNZ0eszYepjSkY\nuBrMvbg3FB0Ayxc9pE0XerTufa0i5GD5PXsMQ/lktWL3+9OflWy2kxmXn+B/pDsD\nKJlvWFRUSzI1vy5qZdScWJCNN9nw/+0fk0MKJkaigQKBgQDd0iMeJq"
  raw_c = "u87rnozIKC\nsvphPh4cZZid5ukry8+RKIyE4fALpNvM61ZERD/n/Fb2Ila8SgoEREmgy6YlEYnP\nNZHBEr+Hmwtk9sMbVQlmktyNcz8HxgsVvlfO70u22b/tdFRHhNvqy3SezZf6gzpp\nvYcq8GtaZIaiFZZ6KJaMpmMsoQKBgQDLzd+ySuqzvmqvmf0z3Ha6FLUlOivH64A3\nbUMAYqy150zZdFyd+WYgUl3EA1swxgT9mB5GV8NVNF60LOgjY9L8Y61T+48S9I24\nmH2HkV0Cx9NRkNHurDtkBhHCLnJPYcuk9T1S1tVKI4ykrATH047ANd5+wlG28ywD\ncTJm/RKK9QKBgBfgHGOMagPF9kC2cn264fRBiWApF0o3pnVOVKMdKDLNVtcKAZaG\n5hwm9HH12S5Y99kAZx+acgpaoSFwR9MDwxJzACaKa6mMXee9OWvO9upKs0gU6vCG\nMlFVtGKUAXJ/iOrBxCH7kCvfmTIfmdPz0G6wvf1WwJ8Fj9LKN5of9qDBAoGAGLNo\nBEzuK0DN32CTfqCexyjRV6S4P6+8R3t3nmlXM2jIOKbQvtjGVu6ErMgXWk71teKk\n8LOcWgxR2haDQB7OKIbQMBiSG6MGNjRNKowksLyVURJzTzEStanCpz1H33Uj4GdU\numCNU0IBvseWgL2UVJly0PwuOTU5xWUHzdGoWK0CgYEA2jOnopYvF42V7AWUrnQ1\nRl891ZUTRlmSLJHkJ8uqdvFNgBGT6ie55FB6xdaN8Pxf0rFJb1OnqM6I+ljiuiM9\nN16LI2EKC1yO4Bi5pSZzh/M8jgW6q/PAXVBX5VhHP5fwItPV50IT+fLT49Oq1V/W\nO5SWzhXv7dJk3hWmYdLx+iA=\n-----END PRIVATE KEY-----"
  raw = "${local.raw_a}${local.raw_b}${local.raw_c}"
  retry_limit73 = 3
  timeout_ms74 = 5000
  retry_limit75 = 3
}