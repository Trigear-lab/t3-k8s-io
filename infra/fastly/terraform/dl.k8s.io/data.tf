/*
Copyright 2024 The Kubernetes Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
*/

locals {
  rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEA0L7yLQlabbTYuchKVtREEP0C+Fi6ehJiueDUOnOfHILz6xAW\nxJHaGjbZbyzR9HSfrPT2Fz99QTFhZTtxoYHUy33pRQ1FjQuHir1iyTjBgVw5RFlr\n6fa1IPqoJAXC32mXPkLrpMkf5aeu8vWNXrPd4hyVIO7gqsE3SZw6CGfY6ufbqvma\nO6gD37rOBG8LAXpxmC0vcd0qwJlJ6Jw3lf+i53tr4DnDQwQ7f1OHZH6VyUtth4fD\nKtV0rMIr+ymUDiPvAvQxYdggIVxdXSkP55H8kuIXoosy3iHAUvT+dutYr+rtaizV\nypoSZw4y9M+jdoQGm/4hESHEUq9jSQX4bOVJpwIDAQABAoIBAHrGdAYNJES2Q2ox\n5ZdgTZB4X5DWDwfRXIPbOrgOXR0V4IT2940yA8e7TvPWtr5DAc9mXH+b9f2sH469\nAb5ucEwniFX20lt81oHBliKn4RhGt9/9gD0hv7Lf+pkFUnK41h3mmlZXfQ1ELN/1\nkOqMfAqLqSKvnTCRaAVBf9iFy82M9Te1n59NbbuZIfjrSc3pQn2gOw3Of7ox09SW\nunzqEnFH/md12ZjrgYDWrJI5XaXb6SptRqsbhQDM7kZZ/GuRF/p/NhbUHaSbzPhb\nXvPLjPJXZdQ14NTEpUgHacn4o1vlAOfxzXbT2QkZUtz7WP+jW6d1nFBtw4ATlcIq\n6wrBoIECgYEA8Sz8JxXm43wkDo1bEPD7ZLnHvqn6MP8qpU8gCLxfdWvj6BzRg+XZ\n5nec402jLMqypOjlRWkmba9Sm2f1zNlxqH7M8u1GztJnOnyV6UkC75PyOzKM09aS\nGBo1ghJJxSp0dP4TQLtwYJYKl70+7Pe7dzVyUECvSFuwTGrB/e9/iQcCgYEA3ZOp\neuzRNITbSkienkJCjr4MOoHE/9Wjal1nM8fIe2d3KOmRLZzqZimmX5jX4LRcrAvK\nRBtGcAPkRhpac99RTO8+ryxVkXx7ROFXy2KYxNS4yhHmZu2z9XGN1f1oTh1xSOc9\nh49HxJDGo2x+95Z9rR9DF/u/q9ZTpiANCFv5MmECgYEA4QJvXqf4elTf7xPC2tN6\nOEd8LE65tezbBNAFuyDEjvDR+USp1L0lxvfhz9AnZSrX8TO4dEHeMIdaMtOTaEOW\n3vUukZb+cQesd8y0sKoFqzAE12YaLaoLM6GAOpKFcQZjEKPbopE+D17tExTlGIEo\nzdd3h5hR8Nhaa3FO/HPuMRECgYEAzztBcVR3vXTcW7dbkoxKD5KzgSzJgLTgp6Q/\n12/sk24LRlpci5qMp4wgrJwYm3JUkhxcyiHwWOdq4h3XpzOfqCLCL7d5OB6Cc8OG\nBxRp6P1C7sqbAH0kqFPR4eelXBmxUAvlwhlBeBgnj8TzYsB/PiFU8ONlOmOzzFWB\nmuXaRUECgYAs+qmlEDuxHvlKs5HEXXaDA8l1Nhd7yvLschL1Ffuee6FjmEcvesri\nJxqf9RH8wELnk9cpLVKf1MPqmC8RO9pA7a84kG0/x3R8IjHxhGoatJTcKkb9EaWR\nHYDTRyEZ40C2hQb/Epwb0ppulyXsYTPJBccKV9qS/UX1Ldr6JXBWSw==\n-----END RSA PRIVATE KEY-----"
}

data "google_secret_manager_secret_version_access" "datadog_api_key" {
  secret  = "datadog_fastly_logs_streaming"
  project = "k8s-infra-releases-prod"
}

data "google_secret_manager_secret_version_access" "gcs_reader_access_key" {
  secret  = "fastly_reader_sa_access_key"
  project = "k8s-infra-releases-prod"
}

data "google_secret_manager_secret_version_access" "gcs_reader_secret_key" {
  secret  = "fastly_reader_sa_secret_key"
  project = "k8s-infra-releases-prod"
}

data "google_secret_manager_secret_version_access" "fastly_api_key" {
  secret  = "fastly-api-key"
  project = "k8s-infra-prow"
}
