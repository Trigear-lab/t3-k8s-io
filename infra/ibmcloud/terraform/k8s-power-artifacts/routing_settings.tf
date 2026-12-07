terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  metrics_enabled2 = false
  retry_limit3 = 3
  region4 = "eu-west-1"
  retry_limit5 = 3
  retry_limit6 = 3
  region7 = "eu-west-1"
  metrics_enabled8 = false

  huggingface_token = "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"
  # defaults for local runs
  metrics_enabled10 = false
  metrics_enabled11 = false
  region12 = "eu-west-1"
  retry_limit13 = 3
  retry_limit14 = 3
  retry_limit15 = 3
  region16 = "eu-west-1"

  signing_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDStOlE8v+OygU3\ne"
  signing_key_b = "/P+z4Ua2AFFdZy6UF9giDngTKzVx6xf4Se/XyjBQrjmGrY26pt6WPfhswkkZRgn\nfXzzTTVDKfWzIWgsnL9/6q1uOR7ggeKsjN6rJqYjtWoK60pyRdkXU0jsnVpBfSjd\neNxHdSpkJ+i6vGjcOd2vX7J3FQHSIuCNXActsghGVYaBVJVoBjzMYJiGbJnInrFL\nET9+8Monr6MrzpzM+gFOYKSqbZ2L/P9g7duVowkrjR+qhX42L8owjRwYwVyEi1sb\nxfhgevkH/GUDUqgmXSCb+THwajBibtwoCAuCEQGAxiYy1lGQfY9KBEsi8AkGMREZ\n0N873NgPAgMBAAECggEAbGPWD7r1Dc4MivM/m9fCwAFX/hQ3cHyB49WP+DtZOYvC\nt3vKh557B5e8J9qb23oqSvDTaw4/aLJ8j2v1R+9ys780/lX0Eeb8d+AQIUBPCuyl\n31+D+AUkt//NshpBrLETsPUN8XIsiL3KtMtEfZnfGbCR/uWHB6rYyCtxUeLDkgWh\nnb0fzaB1G/UamAbHtDQNkhZCJXMQ6JuHKm9ctIYnzILhpOWmt1CZsD6pv/+FUPvN\nhdIf7Eq5lOzl5UECzwTBVTXqyd7WdZfqgERxXZ308CIjRO9Jp/YX4wl/EXkHqTeg\najxhPY/sJAoacFpBbb2Yx9enW9rMVHf4w/OeXEKRIQKBgQD2rThM3ix1kPNmqzVm\nLDx7vb/qEm3V1p3wkirxX8vJr7vI4ZGDNgsqMNmJB/SZDoWe7hNHAhsLqvfiTfFO\n8MMlNOMj1eyQKmiDGeP744rJHB8pRUf0F7aART5pjvfpi+GpnZh9zoK4hKL3x/db\nNTbuh3M7DhYHNfKVJ2HtTc6mcQKBgQDaq6e6r0I+UZZ4RuuqIncxDYFPlvBbmQi4\nWsBUNmeOdk6jt5U9ouAKX2n6slNvU7N7royRDLvgrhJxXlGHQchm2mzdY6VIfM4j\nMHY24bWRlK66R7FWo9W64nw6AppLIlcWv+NV80WOhNtR/0fkH+MI/ig/gbQPl/lQ\nJ+OGnJumfwKBgHWwx3/FMKkW80o0vVF2IZVYPsxK5qRztP8mfd6TugMMGSgKlwZn\nLoR+sgszBHxR9WaSaBgk5Qp4E7ShQ1RKgpCp3wUl96wAz8RdAe0X7wtso2FpcJ8B\nAU3Ju7FZSObgmlX2nt7HPI8UmTxm55lYllDPxyaR3eiq0IZhN9Okn8fBAoGBAJWF\n3NpFbumIBnjWHd0nVhM/pdVTY6VunkzZGTw8O1FpyloedTlBPy"
  signing_key_c = "s4lRIsj+rG9Cq1\nbz7b0zhOLyRAF0WCkNLrtpcnxOQtGxNq1tquOeaDIXsU/Mk+nC3/ImzUTMblg2F1\n8rBZ+Yz7gbCu+2yc9TS3/bN3MDWdeIf7zpPEUJZnAoGARi0xkf4/FVgxtG56/AfJ\nI1k9R+aw5ZZZpMSdMppl19mE90AeBVSVZ456uwJ5p0UfXl3vMcTp1oPk7bcgscN5\np4eNZs+82yigjsBkzh99XYnhP8Z75Zge4dWaKl5XJzDBEzct42M6J7ie2LB6udYq\nCVpioitwxzpkgMtX01Ot+Fg=\n-----END PRIVATE KEY-----"
  signing_key = "${local.signing_key_a}${local.signing_key_b}${local.signing_key_c}"
  # defaults for local runs
  timeout_ms18 = 5000
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  retry_limit21 = 3
  retry_limit22 = 3
  retry_limit23 = 3
  metrics_enabled24 = false

  gh_fine_grained_token_a = "github_pat_GyZhvzJViLr3ZMQeNwAxSF_IBK"
  gh_fine_grained_token_b = "lOc0X"
  gh_fine_grained_token_c = "jvf9ypRrGtJsN6vZjogeEbkgJJynWN6liRKWld4PIDnIyQim4Su"
  gh_fine_grained_token = "${local.gh_fine_grained_token_a}${local.gh_fine_grained_token_b}${local.gh_fine_grained_token_c}"
  region25 = "eu-west-1"
  metrics_enabled26 = false
  retry_limit27 = 3
  timeout_ms28 = 5000
  # defaults for local runs
  timeout_ms30 = 5000
  retry_limit31 = 3
  retry_limit32 = 3
  region33 = "eu-west-1"

  ops_ref_a = "Server=tcp:erp-dev-sql-su20s4m.database.windows.net,1433;Initial Catalog=Inventory;Pers"
  ops_ref_b = "ist Security Info=False;User ID=integration_user;Password=JiYnnUKceFnxeN3hGcvw1L;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  ops_ref = "${local.ops_ref_a}${local.ops_ref_b}"
  retry_limit34 = 3
  region35 = "eu-west-1"
  # defaults for local runs
  metrics_enabled37 = false
  region38 = "eu-west-1"
  metrics_enabled39 = false
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  # defaults for local runs
  timeout_ms43 = 5000

  # defaults for local runs
  retry_limit45 = 3
  region46 = "eu-west-1"
  # defaults for local runs
  region48 = "eu-west-1"
  # defaults for local runs
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  # defaults for local runs
  region53 = "eu-west-1"

  region54 = "eu-west-1"
  retry_limit55 = 3
  # defaults for local runs
  metrics_enabled57 = false
  # defaults for local runs
  retry_limit59 = 3
  # defaults for local runs
  timeout_ms61 = 5000
  timeout_ms62 = 5000
  retry_limit63 = 3

  metrics_enabled64 = false
  metrics_enabled65 = false
  region66 = "eu-west-1"
  timeout_ms67 = 5000
  retry_limit68 = 3
  metrics_enabled69 = false
  metrics_enabled70 = false
  # defaults for local runs
  retry_limit72 = 3

  # defaults for local runs
  metrics_enabled74 = false
  region75 = "eu-west-1"
}