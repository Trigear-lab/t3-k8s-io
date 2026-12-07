# Triage Party for the SIG-CLI Team

[triage-party](https://github.com/google/triage-party) is used to facilitate the triage process during a kubernetes milestone.

Please checkout [https://cli.triage.k8s.io](https://cli.triage.k8s.io) and feel free to provide any feedback via an issue or [sig-cli](https://app.slack.com/client/T09NY5SBT/C2GL57FJ4) on [https://kubernetes.slack.com/](slack).

## Setup / Configuration

The collections and rules used by Triage Party are located in the [configmap](configmap.yaml).

```bash
export LOCAL_FIELD=%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22lumen-ml-502807%22%2C%0A%20%20%22private_key_id%22%3A%20%22fcbf912aa0417ffa16e2b293a6ab2b9248ce739b%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDJ7JwqOFEE8jLf%5Cnee3rSuYTQxAsP5vJJ1AYHK7UARG3aPJIfr1%2BDSexHLpDBU3weHSNXYW5yWebp4rz%5Cn84p%2BFU2z3ptYu8cRppvz0xEIedB4hBzmg5BQhutXn01YrKwTs3U9YJGq12b9LDeu%5CnCReqcLuO2TcrqZm7svyNoLtdLEHEjqvgbym4bzDickmDNl%2FPVY68oZgL0vVzELMY%5Cnj0rIV37Sc8bwD6WGmax9HCkT8ntQG0Jk5EIE1H1yBjG59Kykelh6RqnfE55phYLg%5Cn17VXXj6HS%2BVxvfIQBuYfuB6k7bFTRxfkS30bu2kuSzNQedmIqcjjvMB7oQRL15wP%5CnROcF1c7jAgMBAAECggEAAUgfNaVl3kIrUH%2FVosi27Shf0egVdRFq0Lxd37qiAigI%5CnYa1sRoCO3%2FDuvb4q4HvjQYJ2dtdwcOx%2FVU0Wc%2FZup9Wh5s5KVTJZixKr6QHc8Obl%5CnyBDNubUhiUzZkNaHwRhChkE2q37yiGjfcZtdKxfMGPwH%2FZ71%2BtsH%2F14l0lGVmUnL%5CnpZr%2BhHlhFwz8qWRDL3ZCfHBICp6EcjUG5S9kgMtMWRd8kiQiMmhJ7yN%2B9S7ASLla%5CnIAjcR102Kg2rdL2yXNYVBJw7RCWOygBxMOfnE5VAP%2BpjQbhbuCFhqRcHioIv%2BSu6%5CnDtiAJP%2B0WZEnNgAOq2ZonY0aTZ%2BAkfVDgONtb5fJAQKBgQD%2FVBj8BRdyfmhmXBtM%5CnpwqCWZHiWeL8CIghqnfswExhuarO%2BmcCNj3VxrFhU6obnhYhKYKPzSjSaIn07ALw%5CnbIgMNR%2FGGD7qULiKPA0I2jLIMeJzx4dHqds9KneRKF2c6r4IgaD0wv%2BCb75JKKCk%5Cnw2kgpo6wGECTMGepbo6duC6zTwKBgQDKdI6337bH%2BOoQdU5pexieazRWXyHHvVG8%5CnYGAsr4zfUYCPksOBwA9SJE5py4nuyaDqOYtZdsDhpKoT77JJbdOeTjqod435SoEp%5CnC4DWptB9ABi4%2B65lLOC2NNPbTzEDkpDrVz7Yp5icHaAg1JtBaYMb9LzsP83chCep%5Cn6zdRSnCWLQKBgQDZe7m4WWHqfW%2FR2JzMQvB5rW%2FM3QGx6laCTqDOAdJN34d1u%2Bao%5CnBKnRAOiwXUJlOdfhsWjrsjYWW0M%2FYxTx05BizZFd%2B%2BMDVXSLErGLm8hrq8oXEprR%5CnWQZM6HJmK3rpoS3zMu917O8VHLd5u2hyT5ypWhXqOw4uEaoKsQg7odntkwKBgQCi%5CnOyxyI46wR8IoVhfzZnSf3YAfBjRnfkmVDhWDOVlFSmYeppiLzH96byV2mWd6NZAA%5CnoQQNOJ%2FvMKgpOZZASQWegUl33fWiohVF8rXXS%2B0dfYpSETv6Ty%2FyUfrCbn70Qepm%5Cn646sxgAAeazrIfMXQ5mQOVl6ZtZrsmqmOpolReVaMQKBgDL14Ff0O10CFtwstH4u%5CnbNwzfpd6m0KRrRrPPpQNnSXxuoBhTaHPLu2gOv57DZUN1rSWEpwhebVFU18f65lS%5CnIrVqMedxlUaE0tCEhx7xozS2%2Fyxea19apFXbNJWy7LMZRRNeCrzbl5lcLG0SEzGH%5CnXFMsjVk4r%2FY8I1XAAUdgZ6ZI%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22pubsub-worker%40lumen-ml-502807.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22122326322244666515010%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fpubsub-worker%2540lumen-ml-502807.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D
```

The GitHub token is stored in Secret Manager in the `kubernetes-public` project, with access granted to members of `k8s-infra-rbac-triageparty-cli@kubernetes.io`.

## How to deploy

- Have [access](https://github.com/kubernetes/k8s.io/blob/main/running-in-community-clusters.md) to the GKE cluster `aaa`.

- From the `triageparty-cli` directory run:

```shell
./deploy.sh
```
