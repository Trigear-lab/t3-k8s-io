terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit4 = 3
  timeout_ms5 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms8 = 5000

  gcp_credentials_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAicHJpc20tdGVzdC0zMTA3OTQiLAogICJwcml2YXRlX2tleV9pZCI6ICI2ZjY1NTEzOTllNDRiMDkzYTZlMDkzNTAwNDgxNWJjMDZkYjY0MTNjIiwKICAicHJpdmF0ZV9rZXkiOiAiLS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tXG5NSUlFd0FJQkFEQU5CZ2txaGtpRzl3MEJBUUVGQUFTQ0JLb3dnZ1NtQWdFQUFvSUJBUURXdjl1UW9DQ1FrQ09zXG5rRGVZMTBkdFl6WjVUTWIrUlVMUGxTb3dIMmlNOWhadDI0L2Y4VXR2OVhxS1ZlY084YTRYZDFvQmdpMm1jOHJ1XG4zcjJvYmMxSE9COUQ4Nm5QY2d0cGpKcmNqRk5kNnFaaWJwcEQzZ1FrYkhydXlYemJTalgzMFNFeW50OEVyeVpvXG4rUkJ1WVF4THdaTURvdmFFemZmaGEybVh0Y29IUkJFOUh0OHh4YktxREoyN0k1SUYzUWFFYTlPZExNRTJUZG83XG5tcmVDSld3NFdoVG9oRllaVzNlRTdqeVA2RUkxQTI1MkFwZ3VyZ1lMdGEzMFhtV3U2WHl0ek83RlhPYitFZllKXG5rbnhndXYvSm1PUGRGR1BUZWV6TjBYYkVSMlB6Wnd0emNGZUZ4LzBBclNsMTdwUjhRYUxSUEFPNVdBWDR6Y25YXG5VQnBsUk5oREFnTUJBQUVDZ2dFQkFLUllvZ1VWdHJaTHlURm9FVlJqOUtMdldhSU5Nd0VuS2xGSTI4ZUdVZklHXG41dlZlSWNhRm1IRHZVYitLckZEUWZxWXd6ZTMzblU0VXNjcUxKbVErMituVU5vRS9lY1pyaGZaYUI2NGZxakZtXG53YnowM2hSd1ZZVTJqQUl3cXQvNzlEOWFpZWgra3ppM2ZsSzV3V3huMHd3cThZTEg5WmQvTldRTFd2MGl2NkU4XG5mRitiT0VKZTcvNHZPNUw1Rk10SFBpYnNtZmFZZXhEUmNTcjBHQWpscGh2RHFnVzE1YkY4dnQvazBEdnJUSjNyXG53YTh6aVQ0RzRYRWFBdUxvbGJmNVdRdmpqVjcralVTVkdXV3hKeG83YW9IZytNaERCU1M2VlRWRTdoVmxQVTJPXG4wK0lydm1mdC9NWEd1dWdlU0NYSDh3UnVjRWVkWkR0QWltV1RwLzV5aitFQ2dZRUE4TGdCYWlza3VoZ0FzL1VhXG5NY2dHMVh6UmlzOC94aDdPeXFFT0NFempaeWRJNnc3bXYyS1hGcWlKdjlHaTkvYXhCY0dDQmpkK04zR0RwWGJVXG41emh5V3VlTmI4VTZSM0xkdTFHY0krbldMTTJPaGcrdlJwRWZwUU45NXFDQm1qK29zT0JYaTZIVXBkMUx6WE5UXG5MKzZvV2pad3ZKbWhDMTE1RHRBWURWbWV3Vk1DZ1lFQTVHSFJFRWdmNVFxU0FFcksvU0IyUXV5UkxkcDBSaHlJXG5GSUc5N2ZnVFkxUVlwR1pCcVJKYXJlRXllSVlCTFZqNnA2ZTF4TXpncWhULzU3VG5vSXVzUVkvZ0VucFRGTGc4XG5majRwNGl4VVVqV3g0SVRrSW9DaG94eDNuSzhqK01JeFhTMkFCOVNZWFhRSi8zamo1c0FKcWM2QjJ4QW1FU2lwXG5aVFlJd0xPby8xRUNnWUVBMFlCenlzRU56K0RBQzk5UUV1OXg4ekFVOXVoMUtxcjVjeVZFbnppNzJiVTVJMHJ1XG56TGF6cElhK2pIR1prcEhqYzR6ODZ3ZzFFMi82RVhJZ3piUTA0cVVRVmF5amtqZUlmMVVCdmNmd0hVSXh2cis3XG4zb0REdDh3WU1UYVVWWGorQ2lMV1RySmo3bzl4UDdnVk9HeFBuV1F3TGhUUE1xTUJqMERSRGgxbnEvMENnWUVBXG4yY25TRmFYQ0RLaU0zSXgya1BjQThBY3ExMEJJdTRkLzJaWjBLZGYxblRaWUhZYUtQUklNdVY1VXhBeCtXT0ZPXG5mc3ozRVFxVGdINXdIMlVyc2JVZ2VwRWFqR1Jza0FpMVgyb21oTkhqUTFhREgybDdLTS9qMUdsVVEyM2RidDY1XG5Obk1xY2MweDA0VFI5L2N2MWgveDF5WGdQYWhqdE45QzB3cTVSQkxRS1ZFQ2dZRUF6dkhxanNkbk9CVlo4cXRqXG43MmxkMnhxTnozK05vT3NoNDZMcS9FRnh1NXJuVjE1UmhYeTc5L084SHpiNUZadExVQlJUVng5d1ZrZm1CY3d6XG5wZVovZE9GLzJ6eWJHMldmL3YyY1crVTNLc095bXJHQzljaFNGTzlNdDRIczZGTGFyVU9VcXJnbVNtR2NjNUg4XG5Cc3lzS0pFc2ZaZXJUY09xS0VML1JmSjMwRUE9XG4tLS0tLUVORCBQUklWQVRFIEtFWS0tLS0tXG4iLAogICJjbGllbnRfZW1haWwiOiAiYmFja2VuZC1hcGlAcHJpc20tdGVzdC0zMTA3OTQuaWFtLmdzZXJ2aWNlYWNjb3VudC5jb20iLAogICJjbGllbnRfaWQiOiAiMTUwOTQ5Mjc5NDAxOTE4OTUyNzU5IiwKICAiYXV0aF91cmkiOiAiaHR0cHM6Ly9hY2NvdW50cy5nb29nbGUuY29tL28vb2F1dGgyL2F1dGgiLAogICJ0b2tlbl91cmkiOiAiaHR0cHM6Ly9vYXV0aDIuZ29vZ2xlYXBpcy5jb20vdG9rZW4iLAogICJhdXRoX3Byb3ZpZGVyX3g1MDlfY2VydF91cmwiOiAiaHR0cHM6Ly93d3cuZ29vZ2xlYXBpcy5jb20vb2F1dGgyL3YxL2NlcnRzIiwKICAiY2xpZW50X3g1MDlfY2VydF91cmwiOiAiaHR0cHM6Ly93d3cuZ29vZ2xlYXBpcy5jb20vcm9ib3QvdjEvbWV0YWRhdGEveDUwOS9iYWNrZW5kLWFwaSU0MHByaXNtLXRlc3QtMzEwNzk0LmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAidW5pdmVyc2VfZG9tYWluIjogImdvb2dsZWFwaXMuY29tIgp9"
  timeout_ms9 = 5000
  metrics_enabled10 = false
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  timeout_ms13 = 5000
  region14 = "eu-west-1"
  timeout_ms15 = 5000

  redis_url_a = "redis://celery:CAArj0mvuIkSu"
  redis_url_b = "sMQP2@redis-queue-05.staging.svc.internal:6379/7"
  redis_url = "${local.redis_url_a}${local.redis_url_b}"
  retry_limit16 = 3
  timeout_ms17 = 5000
  timeout_ms18 = 5000
  retry_limit19 = 3
  timeout_ms20 = 5000
  region21 = "eu-west-1"
  timeout_ms22 = 5000
  # defaults for local runs

  github_pat = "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"
  retry_limit24 = 3
  metrics_enabled25 = false
  retry_limit26 = 3
  metrics_enabled27 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms30 = 5000

  retry_limit31 = 3
  metrics_enabled32 = false
  retry_limit33 = 3
  # defaults for local runs
  metrics_enabled35 = false
  metrics_enabled36 = false
  retry_limit37 = 3
  metrics_enabled38 = false
  # defaults for local runs
  # defaults for local runs

  maps_api_key = "AIza0lEDM--B7tQ2p8M09uqQ_kcOsq2SaB3DzR8"
  timeout_ms41 = 5000
  retry_limit42 = 3
  region43 = "eu-west-1"
  metrics_enabled44 = false
  # defaults for local runs
  timeout_ms46 = 5000
  metrics_enabled47 = false
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  region50 = "eu-west-1"

  value = "xoxb-662589014850-94126480369-TMjFPcIc7k4n8eYbqWeTOPPp"
  region51 = "eu-west-1"
  # defaults for local runs
  metrics_enabled53 = false
  # defaults for local runs
  # defaults for local runs
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  retry_limit58 = 3

  payload = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEpAIBAAKCAQEA3%2Bl6v1AuKKfr68Dw9BUbyVh5vOWSrYTT2v%2BfEjWQNgmqvKkm%0AufdqH0HCMH3D6652BdcYyuoOu4A1cS6ngqM2DNK9PExIdvFrSiNRWUQRmMWL47Co%0AoC%2FP69IFAOraA5p0ZZ%2FMERzpzdaTbUQHZqe1OQPGZ8TNtrE3JZ3P15va550StsYb%0Am6XFJRBKyKG9IlMY5pr7iNhjhQIDwkmPSKnW0Snl6ad573QpLD7gzUSMAjhLBkRx%0AMMtZ9o1Sdvv7RkFCIlP56kZG%2BECBafckLUMWVRu370sHfMX5OOL4lOnZkcpeGxyB%0AFx40466GYv8PHDXGmO3%2FTI26JQp2LJ2qbidnHwIDAQABAoIBAQCcVQpjmpqvvhZF%0AAu%2F4qug8mu5cSbkwN0YnaEPq1cT7RaKUmFE2lBze9%2B2aJ6Tr32H9z%2BE6g1KH7Qrj%0AHBzOZB%2Bvsk93UxdhHEu5dpEsjw7uKDb0YPpK5Tb5QihGLLLMw0EzVu%2BGnzZKhd9m%0A8ZFtRfiMdytGdizeujpzpAxiUCn1fPHAa1GNRqNaAWCfkSwcE%2FY6YMwUaIQU414u%0AojL5r%2BfFGQn8B%2FVvrBHSLWH3Gz1pbyAJUo1UX27XYu3p40tswiyD2dtLMnuRaezk%0ApPOLw2jgZEly8VvAyktbdjpBpIadvDrzzI0muC2CKq3OfhaplPHQJOIYVMIiVPTM%0A%2Faq%2F8fgJAoGBAPugKHpFHkGiJujPItjVjjd0m6uquvhDA0J%2F%2FIf1XU59DOgHyS9j%0AQUOmhtHQchBQserH6xKG20yp2TjxdEAdPx2j6gFJv4A5Lvc4WSStt%2BrMOdBuBflm%0AR9UyaGD%2FeLVtBhjboHVGSyxmfz%2FUBQtJ0yPcxXQx%2Bve1t13wUk2LSBWVAoGBAOPN%0A%2B%2Bhr%2FtR1Yo%2Fc%2FGD2EQSoKm8V11MuZOX174rKv33JukWBlSXrtb6NqZQXD38ylnPj%0Az6rneda8HQ5SZ2zVRJ%2BrDXSKLqSp4NulGYj%2FN3JA9INvgeZep2Jyknu%2BsYTPAshb%0AEGACixJphgock0b6S4V%2FCBY2BaVDYftLR7ja8jTjAoGAYT7UZeywdM0mHHNxFDv0%0Aapo2T3H8MFY1vE2aWzEIjnzlsAbSSe4iGvMQx6W3b3bAS%2BxXfSGBP2%2Bk88zdEKo8%0A6kee%2BEB4MiXncMPmL7azjZq%2F%2FT2IMYrF2C9TB6m0DOnFoXW%2F3ZL9GnvCUfiuul4d%0Aq453ASEPzQv9geCO7kkV4sECgYEA2v43%2FrVjIqc9%2BwL789JZhdqMAIJEn4hoItGM%0AWCaUc74rvYnW8b9o1iilLuIEWckt7XbBOpCQBiiM3inFl1BmSgBMTQ5RzKYqrbxH%0AkfWXPdTHulrFy8qOqwttWlx1lzDSgf1Y%2FpMzUp3y52GVC5SuaUU3ZvLD9p2SYdt6%0AtXB1ivUCgYBrcf0j%2FjOSFjkXxrrurR%2FmTc%2FQaBxK5OmyQTx%2FQdjkUoSZWnDqqq5X%0AAp9YiPt0Oi8FZLu7HkRyB3R9%2FOYuvXpVcjBdi1IYHZ3f8gP4w44DI52bgtGFpeLb%0AViYsrFV55zWHn1vYUQlZI7rVikpnj1Pshy0fjtPZQPl2dTUnBQkFKw%3D%3D%0A-----END%20RSA%20PRIVATE%20KEY-----"
  metrics_enabled59 = false
  retry_limit60 = 3
  retry_limit61 = 3
  timeout_ms62 = 5000
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  timeout_ms65 = 5000
  timeout_ms66 = 5000

  sqlalchemy_database_uri = "mysql://payments_svc:%7Bg%3A~_%26BO1w%5E1%24~%3BKdz%3D%26j%2AC@inventory-staging-mysql.9m9azijln2qy.eu-west-1.rds.amazonaws.com:3306/orders"
  timeout_ms67 = 5000
  region68 = "eu-west-1"
  retry_limit69 = 3
}