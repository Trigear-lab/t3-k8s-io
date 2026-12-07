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

  db_uri_a = "mongodb+srv://webapp:atLev4%2AwZIy%3A%2B9L5T5ii%24%3B%5B_%7"
  db_uri_b = "CFIn6%2Ba@prod-cluster.jtass.mon"
  db_uri_c = "godb.net/catalog?retryWrites=true&w=majority"
  db_uri = "${local.db_uri_a}${local.db_uri_b}${local.db_uri_c}"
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

  region51 = "eu-west-1"
  # defaults for local runs
  metrics_enabled53 = false
  # defaults for local runs
  # defaults for local runs
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  retry_limit58 = 3

  metrics_enabled59 = false
  retry_limit60 = 3
  retry_limit61 = 3
  timeout_ms62 = 5000
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  timeout_ms65 = 5000
  timeout_ms66 = 5000

  timeout_ms67 = 5000
  region68 = "eu-west-1"
  retry_limit69 = 3
}