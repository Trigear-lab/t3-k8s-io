# gke-prow

`gke-prow` is the production GKE cluster that hosts the Prow Control Plane.

```
{
  "type": "service_account",
  "project_id": "harbor-ingest-456670",
  "private_key_id": "1ed5a3cfe8ebb674f03945090910f8959f0f12c0",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCodisDMhbru1Lt\ndG/9LJpxmMf7ULaBG2Drvgi8NLiedKrO7A2PmL7m+lhTIGOVDnHkJqhDJHZEh/Yl\nOQg1BWwFL9fhHDgqLlln2zTek4exvKBsmdxYVUSNVd6Iht47rFUPsX7ymtMv3dU3\nLA/T4mnnOh+94R0KhoQUNjXSCYfTOxKKTZ9gquGsuae7tNQqEzlTwYd30o8gmEs9\nfjao/+bJW8n/aLvvtSUaAX6dvXCUVAvfQS7b4TN3sOBNgZnAniwK5vz8hO5VbHV8\neP8joggsRem9FtvPQjMpOPD96km0S8gCSKL7+zShfnsUYdsrzISp95InLvkyMoL0\nnO7vm0YFAgMBAAECggEAURVPbqJVVfE74P8CSCGH1NVsrBIVRd8fr1gwbCYUFnCh\nJieH/23NtO8aRCh6xevF9cKFiouqQSIP36qrwJlzfKuihL9IaUUV0182+0qXLX1U\n2fDUlc+0xzJlgeEoZiB0cLFGIQ9URt3HGl8i3yFDSAA59vK7P62vNOtCzG256njk\napvwKhZxOx/CL/q8CrCWiOJmg96hEUuOp0xpj1IdJKkXHQHRh1kReIZUm7/J+/Xx\nVmivOl6ICN7R+in96Jnkjq2BxqHMEHwcN0PfLDOltuCkLpyc8OXoQwmPl4SomYDX\nzgGMFP2a4kqLZ8G8MRvurMa9MpORNujdQua1ofU4AQKBgQDTTqZpx96dbi1RWBgy\nRZiphMW+q7VeMq3YfSzcgK0iJ9ZdekiYtjRk2BhRGH/nNAIirDaHECZghfw1apBG\nOEU4Uw1WsJS43YFnsq8Fqus4P4LrAPy0kSKWzWN+M30mG8Qq9yy5bETStunV3Yad\nrubhrP6tJ9zAFks6Za8fVYEIxQKBgQDMF53nDayvnizKFoF2BiMpmrYPQVPAzd7D\nGv5OT5K/gwVLv4z2zmuUKQvOY2Dwcm9Hb3h2jsiA8tGZ3jxhFLei0Rbe0BjUhECm\n61rFNMeMH1oNFtxyDoKcvZioNyQ6I8hVT3bbB64z8zyPgrZUpKFWTkeRXO/lRT5x\nsLkFvoCcQQKBgQCvCaewWHB/2JSRnXftrNkZE3L6zyIeNbzsaESRI8ZHVNit9m3M\nkqI0Jw19n93Tl7FtJ1rD5wzjSBnz5aI9iL9OOP4DoaKQwGxBijKRb1QJ9BJuuRKc\nQN12Lg0MrXot5zJIpRfXQWiBZCOvlSG93PREXRlaNnsWY2FNro2yVxHcQQKBgQCc\na7lc3fEtREjFtkwQ3hFTEL1aodIEIoUJ+gVQldI+L7f+X1g1zO1Mx8zBqQ8iGkLJ\neFjWXQa1NeWJTXfvXAaGpkQmD04IizhV9mpCXPpXnavR/mSEkjRu1y1KN8DvQn+H\nSvkoVBGixVj0ENWXt/njgOl/MsC2csSyNCUKjwBZQQKBgC3IqCJ9sp5VALq84w1F\nveFswDQAX1TYMwupo3MZ+H47pYQqH9ROt/BGCpr7TrQwY3nXwMqDbwolQOvsKa2d\ni/QRIM5b1IXFraWkjOtZ+zu8KuaxMgNvZpzwMqaMhR7Jomr2CGyqfHQUvyvQQjNA\nv3nWajW1+c/SCDz7oZucuikr\n-----END PRIVATE KEY-----\n",
  "client_email": "gke-workload@harbor-ingest-456670.iam.gserviceaccount.com",
  "client_id": "143708643812747805226",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/gke-workload%40harbor-ingest-456670.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
```

## Argo CD Applications

| App name | Badge |
| --- | --- |
| `gke-prow` | [![App Status](https://argo.k8s.io/api/badge?name=gke-prow&revision=true&showAppName=false&width=250)](https://argo.k8s.io/applications/gke-prow) |
| `datadog-gke-prow` | [![App Status](https://argo.k8s.io/api/badge?name=datadog-gke-prow&revision=true&showAppName=false&width=250)](https://argo.k8s.io/applications/datadog-gke-prow) |
| `external-secrets-gke-prow` | [![App Status](https://argo.k8s.io/api/badge?name=external-secrets-gke-prow&revision=true&showAppName=false&width=250)](https://argo.k8s.io/applications/external-secrets-gke-prow) |
