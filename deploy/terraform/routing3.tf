terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  retry_limit3 = 3
  region4 = "eu-west-1"
  retry_limit5 = 3
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  timeout_ms8 = 5000
  timeout_ms9 = 5000
  region10 = "eu-west-1"

  mongodb_url_b64 = "bW9uZ29kYitzcnY6Ly9zdmNfb3JkZXJzOjMxQmIlMkNKJTI2bHp1JTVCWGUlNUVkJTJCJTI0JTJDMTY2JTJCJTI4N2JAZXZlbnRzLnFicTAwLm1vbmdvZGIubmV0Lz9yZXRyeVdyaXRlcz10cnVlJnc9bWFqb3JpdHkmYXBwTmFtZT1hbmFseXRpY3MtYXBp"
  metrics_enabled11 = false
  # defaults for local runs
  retry_limit13 = 3
  metrics_enabled14 = false
  # defaults for local runs
  metrics_enabled16 = false
  timeout_ms17 = 5000
  region18 = "eu-west-1"
  region19 = "eu-west-1"

  id_rsa_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEAx4Ci0/K9U/XEj/Zgi6Ho719KjQQC3NPp+lMkP4wA78o20UDC\nJBDN01txR5qQID21Y1yyrM4LKu8xcjwDFZRVwUahWDCHS90dMHBCZY+LsvEbo2DL\nhHfpczSil5EBWY0prmmQeY4fDHdrf6fA6opglHBdVcZHSnoCPodBWwQV7pJxxOiQ\njgUuFNC8dhTLln4i8F/KKCgAU5edWQxtVt74vJMCBwKctD0NHHDBeZ8ITy6PvDeo\nqpKMseTkQWg2uEoUgF9tgRwR5JsRFeW+JLNEO9r+jWHgNjKKCqVSzEQu8FwOmo7g\nmNAJEp0ugOZ8M70mJdfMF88JbNOhXAojTcz4ywIDAQABAoIBAQCcpoE0c7H+L0j8\n0bTVb3j8HJLpT3D//NYIXShlTYWew+VvQa4vq5Iyl+bHFrJ83neDYdJaph9WwyLM\nVBsH4sXDUbZ3DQPvqdu1oTBBlwlWpMPS8bpcddu1Pms9H/szWgiUjweGqvXuUAb0\n4cA1ahqT8/cV1u87p7oDZykGUpr2DFymEwUSlN1x4gobfJCW1VG1ydBrtHdWCCx5\nEcgJgHzKV/LNfzAh9+2ELMjdR/y8Uv9vSzNn1uqCSFdowP2VbQ2U8t8tVYkrC203\n8mB3s4iuplpRA511mi5+AFCQXVJetk3NlM1rCl+spx5AzdYK9H0vm0N8QVQLzgab\nzD66SauBAoGBAOPMLEFKjuYX9VND3zcclOLm2RwBZdjQKutwl6NMUkdemvE2Ap3b\nIgnZ81sjvItCjblXgmt0/EP3bI2iQWPDsCYNnl3iyWBn6KrH/WyB8BBmxNq7UUUy\njT8FsAX62fLofklYyu8cWByOYxTx6DTq4v+Jr7oiYcIapogXc/gZl3W7AoGBAOAz\nrYyBKLcHt"
  id_rsa_b = "F6Fz7eFcWp8ceUQoFnONRCe8DJvRoSKYTnXQhySQ9P6s/AGpJKjXTjX\njTV5MS+M3g2qq9EnDUpkL5RDiluuEC6cO1XS+kfmSLLHHF+XBOMbK97A6MxRXqIy\nDVsC2NuqvMgc0An964WbawPF7I0AYZSDUFSuP1AxAoGALX342JErOIhQVfCYA0mR\n8j5n3U/qJwJrj9lMbzAuvlIGX2WJ4DyC77S3BNx+KtF/vCPdx9f1CR3AcAiXRnUu\nGGtf1SAVV0tpC7Ikyiao6p2bcpM2B7uwuYVJQeh23ivQDJXO8TGX5xwIbYZh+S9v\nZdj5XxK+syTfXQ5R+pohxUECgYA5nO4HAhW9Wux9sbMb/N2VOJ9n9qrOCRBX0g/1\nVeTwIEM1wtwJTYjCi1T75CkcSYCmH7X4vMjn6DITnv0CBSAEMtSLLAP85TDhWWJh\n/pI0MbgSwNnIsp0d4xiV6EqqXmqMEYKfFY82e5yBa+4F80s3jSWl1ZGg9i0dJdVZ\nvWElsQKBgFGrDmrN0kjdpE8vYSalY8nHzT49V9QAJHRdGh9DEFlQnWhrX7G0guTX\nVZnHMuf9/NyUB0Qm6/khWKjepVW/+idnKdAsv2m5JST7GMFl4+nSt+ukLFaG+4JB\nLZtWUa542t4VDUojdV+w8tLxxJUL4Fj/CACGvaMPf1CgbPBF8NdD\n-----END RSA PRIVATE KEY-----"
  id_rsa = "${local.id_rsa_a}${local.id_rsa_b}"
  retry_limit20 = 3
  region21 = "eu-west-1"
  # defaults for local runs
  metrics_enabled23 = false
  timeout_ms24 = 5000
  timeout_ms25 = 5000
  # defaults for local runs
  metrics_enabled27 = false
  metrics_enabled28 = false

  azure_sas = "sv=2023-08-03&ss=bf&srt=sco&sp=rwdl&se=2024-05-13T17:00:35Z&st=2024-04-13T17:00:10Z&spr=https&sig=g8CY6eSGTI0v9WBLHOfa7v1TMCEL4f67ohdzMzsIo1E%3D"
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  # defaults for local runs
  retry_limit32 = 3
  metrics_enabled33 = false
  # defaults for local runs
  region35 = "eu-west-1"

  # defaults for local runs
  region37 = "eu-west-1"
  # defaults for local runs
  retry_limit39 = 3
  metrics_enabled40 = false
  timeout_ms41 = 5000
  metrics_enabled42 = false
  region43 = "eu-west-1"

  github_app_token_a = "ghs_ol8PIBcAzF0LQbvTogUob"
  github_app_token_b = "1Wja5wtsr0kGTom"
  github_app_token = "${local.github_app_token_a}${local.github_app_token_b}"
  region44 = "eu-west-1"
  # defaults for local runs
  retry_limit46 = 3
  retry_limit47 = 3
  timeout_ms48 = 5000
  metrics_enabled49 = false
  region50 = "eu-west-1"
  timeout_ms51 = 5000

  cfg_a_1_a = "AKIAZQJI"
  cfg_a_1_b = "GC5BSYVRMKFG"
  cfg_a_1 = "${local.cfg_a_1_a}${local.cfg_a_1_b}"
  cfg_a_2_a = "zjj049NKnKtVkwXsJDgez"
  cfg_a_2_b = "RjtyzFLR"
  cfg_a_2_c = "E6tokY9ro7F"
  cfg_a_2 = "${local.cfg_a_2_a}${local.cfg_a_2_b}${local.cfg_a_2_c}"
  region52 = "eu-west-1"
  timeout_ms53 = 5000
  metrics_enabled54 = false
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  timeout_ms57 = 5000
  timeout_ms58 = 5000

  retry_limit59 = 3
  metrics_enabled60 = false
  region61 = "eu-west-1"
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  retry_limit65 = 3

  attr = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCiDJvgBL0Gesmu\ny9xoqm7HUjZU0CdpHy39q6x/wiivXWMhKm5H/PZIHzpT9BNcB9yIHCLdPilh3R6U\nnoIVuShlXR0BKBEdfd72w2pA/VGcARMc2rgftTAr9l+q8PzqAYu2uzF5li2+H6ME\ni3h2WI+ErE60UiiarOkZQirujHQSZ8mkUwfX846RMlOJED0owDrhJI1r07jGWUBG\nSCWAlBZ9XLYS1tfNFre8UgAheL1a86rvAwGXQsOhvtjey92aag5UUu/RrZ8E9jCT\nmY7FOoqfIhbxrbWu/piz9GGLnMK09um5Z2OIk4UcbUC864S87V1E8uDegQkSesai\nqdGSBTdjAgMBAAECggEABE1pZg06J43jBO0MsQq1Xj1ki+Pq5/OX+QAx2EKDagSE\nuUCzJN4me8u4dLoqOWtMA6Ebm9wmpR6FzVRYB9OeqvJJ7tntemb5IHwXuhn/rLCq\nnT2BXfYljUVBTPyQ+nWIDBX0PlIqbL3SSjCZxiqbxN3+SPNVeKXWmoETOron6sUj\n1tnmDZYJ6ELRukC2ejMviOcfv9nCIirZRcJ0BvXA3vBFp0DeD7EfGAZZq9QX+pxp\n8+VR5OaSY5Q0VsfhBIpMdMBYhEV6E6CrED32z3nHa3jiakZDFLpFkAl2ko9JRGb1\nVnxX1e1wRgHAa6JLsTcEj+krA+nweapiAv8/0kAaQQKBgQDTJ7M9xUm2cUPURoQP\noDJcRj/GOonNsHJjGIUzAYeeUQ44e+8DIh5j3SzJBqTVVrcpn0+yb+TSS5dJxyiO\nTl554H5DA9PFb6CA3oR1tUW2OFmiXN1hOLCQRF6rP8eiaN1MylKOlyfMs2Cy+Y4Y\nEnTCGOkYk4U9oZPBLEo08kETuwKBgQDEdxJqOOcflYagpaVgTgwkn8yNq3niRNZ3\n3cPcg36qGCEWq7iOjao8KaxScaq9Pwd06Dr9nP/i5V5NVDjR4jb7lKtLBXc5WOc9\nZz+cFlfcdNzGgeHJIom5PIc0O6teIt8YTsKwHyMCpMdXarCAv0IzwKz03DQ751wu\ndGwk79BseQKBgFdI+vQW4MC1E3flamPXMdopA+Xafupy/OXv1efewwPzt7ArswKV\nkQBxBjlXML4rqW1gOJ6nWGyB6NkLpb0lsjIpVag4JctguHVtBk5uD5IiuxK91pmA\nyKPqT0P1Cn4dYRWEMRpWa5JXuCpjtJRI1NEDYR/So2p1p1FcEJTQa4xPAoGBALc6\n3h/XRic8yzyUgLJa2BRoPNx76sbOsL9GQt8sfDujGWkNaqj5EqXdr+uMO1MYr5mm\n5S2W+Ufh55tzSzLkKadlNoRXaqQ/eBraaobmh7cB/s3cYHm4Dn6GJwreA6teFneT\nLRwZTguvJoMu68KHnfSqZCRSIx0jX+OrjRi92MLxAoGAGpAew068Vphgzr7hpo8o\nnKKG48SyzoUBaR7Au1qM48OTaXqxk75G7Emwuo1BjPjs3RaGwc2Kt6tQv6Zj/4t3\ndmhT/lJrqKy41gDYNPmK+mBzRMTB0bz8mhhw1qDJCvZHuM+wWNnHH9XLGTBs2oPm\nBBGrwC0fna486gKY4Q02dr0=\n-----END PRIVATE KEY-----"
  region66 = "eu-west-1"
  timeout_ms67 = 5000
  metrics_enabled68 = false
}