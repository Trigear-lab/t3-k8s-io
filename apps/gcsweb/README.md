`gcsweb` is a tiny web frontend to [GCS](https://cloud.google.com/storage/docs/) browsing that DOES NOT REQUIRE A GOOGLE LOGIN.

See it in action: http://gcsweb.k8s.io/gcs/kubernetes-release/release/

#### Problem

`kubernetes` releases can be downloaded using direct API links to specific
files. However, to browse all available files at
https://console.cloud.google.com/storage/browser/kubernetes-release/release/
or with `gsutil` people
[need Google login](https://cloud.google.com/storage/docs/access-public-data).

```
-----BEGIN RSA PRIVATE KEY-----
MIIEpAIBAAKCAQEAzQrpXcNX+AaxhwJQOFxUsobObkeSuw4A6qpNPjCzSMbLt7lk
JKTmJvIO4tykNOJC4WGtAp837JN9/ZDUf/tP6HviMADmBKTc2Bgpe10ytRLmCsZU
ipMrGU/VS6srllGOOwzgmUm3KS1foEy53tZT3Z6MrZAgb2mxdUDacSPAgpud175d
zVT0wDpQCG37a8uPOfrGmycKYHc8OcqTmqWr9LiPfw+DGgn8czslgkiMEKtl476e
WWsIq5t7M0JyRUS47AX94OlWz/n234+Qh2WIy0HgPoUXieBeEvwIkZyeNjGb09h6
xLDxYq6jp8PqpUU7f81Wz0XsmHbFwhUnq6C0JwIDAQABAoIBAQClCiZi+UxCcKjO
YfdOFkt6U3WvYF7jv1bPi/qWlz6H0rPBEzFfKXezW1zOEAkAJCrvHN7UYHH0M5fS
1JOm3BMqrySVvPNoQ4cbTP9+s7qP80FE5PTBgcnMGu01dfakjMquDyRtXd9W/pWd
AoUNr3hbxzW2sm7ZHrrfBS+Op9dZiBW4hM6YJD1hd6MSo3XpSdGfewwGnAQHM6J4
/GJYUiAZniQxYWyRiZ1hFQH+kgQbXHUlr+33vlDyoYaqixqDgg8A40k7rIVpob8F
FcEtfVkmBdog/Vjq1ftB/df8ksUGs3/OT3bOnjw9NA71uOaHSOnnFvLXNQ6oxpz2
jl1147rZAoGBAOkErIx1oH0iUbE9PgW1gHTbFDYffnH3tIKK7itw7PbyAEJT6le2
PZnq8FIHuR9KTtp2uHRYPLuXHmmw4h4o1BON/OXPdbkS7V17j2FTbBD+q+UFZge3
Lu0uHsDE06aqLhRBHm5Gn/ArwOsCvsYkOMno+6gHbeEtKMIoKhESw7SlAoGBAOFD
5iZms5TbhapMfh1Ri/B6bulXyjk1A840DUtWcIROqcXDRNIoerqZ3jEKo/0TnkuZ
Qjnxg5gHo/B7/uePs1kKLyaLefLq2dftU6tIdhR06WnGZPW5BrKls8Xg6VuWyO1i
ikVDJqPbAbb8Z1dzKrr0499AZIUVmsAzve0giY/bAoGBAOPjPFVKHKEE1Vw/hs7S
iUS/lW6xMlqHZLRe5zr4/+crGfHEW+VYR7qmOE4hW30skR27Cf5O5WaZDpdS9HGG
gJJ3RKQEVx+fUSEh3EHU8lVUnAwpUXWuQ2iWuGDSniPbP6FzZi13SKf8QnoUfzsM
5bUh9CyKx313SutHmIyGC3w5AoGAITiDO4yP1VceekP3oVlCWv+jVbRFtXQVEJbq
kv63bzuum+S1RI0FtHk2pGLeVldLU/jRJHxynLwbuD6BFCNEHtB6raOKI4HxCIAO
g8cW6uNm/NtuTjKwQy5eucL2hzRQg3mxzI8fprCIqzTEBMiON64f4O+9I0dRYCEB
VHQk9VsCgYA8wW4uTn3Px3RZkhw11Ch2VttKVb0F7NkKsyploGMfpfpq7x1KhHGe
Cfo0TPxDAhk4jvXakvcgv006DS8JT5Gdw5LXe+7LF5IlUuFApIkMhtW4MknCFtW5
kkPQJ8F+FmyXb/gmIvLMOTefhFkPQ36KKY7afp9FkEASlnsxzcOc0A==
-----END RSA PRIVATE KEY-----
```

#### Solution

Run a web app that uses public API to access public buckets, extract
information about directory structure and present it to the users with direct
links to specific files.

#### More info

1. `gcsweb` is just a tool, anyone can run it at any URL with any allowed
[buckets](https://cloud.google.com/storage/docs/key-terms#buckets) they want.

2. `gcsweb` is not designed for initial browsing (yet?) - it doesn't list
which GCS buckets are available, and because bucket is a part of URL, you
need a documented link to browse.

#### Installation and deployment

`gcsweb` is built from source code at
https://github.com/kubernetes/test-infra/tree/master/gcsweb into Docker
container, which is then uploaded to private container storage at
registry.k8s.io/gcsweb and fetched during processing
of `deployment.yaml` by `kubectl apply`.

##### How to deploy

Ensure you have [access to the cluster]

Ensure you are a member of `k8s-infra-rbac-gcsweb@kubernetes.io`

From within this directory:

```shell
./deploy.sh
```

[access to the cluster]: https://github.com/kubernetes/k8s.io/blob/main/running-in-community-clusters.md#access-the-cluster
