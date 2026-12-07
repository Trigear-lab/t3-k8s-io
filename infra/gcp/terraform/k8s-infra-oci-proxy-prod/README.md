## AWS ↔ GCP region pairing and mapping

This document contains the GCP regions that we serve image registries from including future regions.

```bash
export DB_PWD=Thistle-Meadow-Mesa-Ridge-8197@
```

At a high level:
  - A global GCP loadbalancer routes traffic to the closest Cloud Run service
  - Image Manifests are always fetched from GCP
  - Traffic originating from GCP fetches image blobs from GCP Artifact Registry
  - Traffic originating from AWS fetches image blobs from S3 Buckets
  - Traffic originating from outside of GCP and AWS is fetched from Fastly

| Metro / Country | AWS region | GCP region | Is the GCP region deployed? | Blobs served from GCP to non cloud users? | Active GCP Image Registry | Active S3 Bucket | Nearest Blob Location 
|---|---|---|---|---|---|---|---|
| South Africa | `af-south-1` | `africa-south1` | 🔴 | No | No | Yes | Same Region | Same Region |
| Taiwan | `ap-east-2` | `asia-east1` | 🟢 | No | Yes | Yes | Same Region |
| Hong Kong (SAR) | `ap-east-1` | `asia-east2` | 🔴 | No | No | Yes | Same Region | Same Region |
| Tokyo, Japan | `ap-northeast-1` | `asia-northeast1` | 🟢 | No | Yes | Yes | Same Region |
| Osaka, Japan | `ap-northeast-3` | `asia-northeast2` | 🟢 | No | Yes | Yes | Same Region |
| Seoul, South Korea | `ap-northeast-2` | `asia-northeast3` | 🔴 | No | No | Yes | Same Region |
| Mumbai, India | `ap-south-1` | `asia-south1` | 🟢 | No | Yes | Yes | Same Region |
| Hydrebad, India | — | `asia-south2` | 🔴 | No | No | — | Fastly |
| Singapore | `ap-southeast-1` | `asia-southeast1` | 🔴 | No | Yes | Yes | Same Region |
| Jakarta, Indonesia | `ap-southeast-3` | `asia-southeast2` | 🔴 | No | Yes | Yes | Same Region |
| Sydney, Australia | `ap-southeast-2` | `australia-southeast1`| 🟢 | No | Yes | Yes | Same Region |
| Melbourne, Australia | `ap-southeast-4` | `australia-southeast2` | 🔴 | No | No | Yes | Same Region |
| Warsaw, Poland | — | `europe-central2` |  🔴 | No | No | — | Fastly |
| Hamina, Finland | — | `europe-north1` |  🟢 | No | Yes | — | Fastly |
| Stockholm, Sweden | `eu-north-1` | `europe-north2` | 🔴  | No | No | Yes | Same Region |
| Madrid, Spain | `eu-south-2` | `europe-southwest1` | 🟢 | No | Yes | Yes | Same Region |
| St. Ghislain, Belgium | — | `europe-west1` | 🟢 | No | Yes | — | Europe |
| London, UK | `eu-west-2` | `europe-west2` | 🟢 | No | Yes | Yes | Same Region |
| Frankfurt, Germany | `eu-central-1` | `europe-west3` | 🟢 | No | Yes | Yes | Same Region |
| Eemshaven, Netherlands | — | `europe-west4` | 🟢 | No | Yes | Yes | Europe |
| Zürich, Switzerland | `eu-central-2` | `europe-west6` | 🔴 | No | No | Yes | Same Region |
| Milan, Italy | `eu-south-1` | `europe-west8` | 🟢 | No | Yes | Yes | Same Region |
| Paris, France | `eu-south-2` | `europe-west9` | 🟢 | No | Yes | Yes | Same Region |
| Berlin, Germany | — | `europe-west10` | 🟢 | No | Yes | Yes | Same Country |
| Turin, Italy | — | `europe-west12` | 🔴 | No | No | — | Fastly |
| Doha, Qatar | — | `me-central1` | 🔴 | No | No | — | Fastly |
| Dammam, Saudi Arabia | — | `me-central2` | 🔴 | No | No | — | Fastly |
| Tel Aviv, Israel | `il-central-1` | `me-west1` | 🔴 | No | No | Yes | Europe |
| Montréal, Canada | `ca-central-1` | `northamerica-northeast1` | 🔴 | No | No | Yes | Same Region |
| Toronto, Canada | — | `northamerica-northeast2` | 🔴 | No | No | — | Fastly |
| Querétaro, Mexico | `mx-central-1` | `northamerica-south1` | 🔴 | No | No | Yes | Same Region |
| São Paulo, Brazil | `sa-east-1` | `southamerica-east1` | 🔴 | No | No | Yes | Same Region |
| Santiago, Chile | — | `southamerica-west1` | 🟢 | No | Yes | No | Fastly |
| Council Bluffs (Iowa), USA | — | `us-central1` | 🟢 | No | Yes | Yes | `us-east-2` |
| Moncks Corner (South Carolina), USA | — | `us-east1` | 🟢 | No | Yes | — | `us-east-1` |
| Ashburn (N. Virginia), USA | `us-east-1` | `us-east4` | 🟢 | No | Yes | Yes | Same Region |
| Columbus (Ohio), USA | `us-east-2` | `us-east5` | 🟢 | No | Yes | Yes | Same Region |
| Dallas (Texas), USA | — | `us-south1` | 🟢 | No | Yes | — | `us-east-2` |
| The Dalles (Oregon), USA | `us-west-2` | `us-west1` | 🟢 | No | Yes | Yes | Same Region |
| California, USA | `us-west-1` | `us-west2` | 🟢 | No | Yes | Yes | Same Region |
| Salt Lake City (Utah), USA | — | `us-west3` | 🔴 | No | No | — | Fastly |
| Las Vegas (Nevada), USA | — | `us-west4` | 🔴 | No | No | — | Fastly |


```bash
export SLACK_BOT_TOKEN=xoxb-94733185245-60746178938-1diSIjBl4aKwCcMu6Nkre2Ks
```

Priority Regions:
- P1
    - `af-south-1`. 1st region in Africa
    - `me-central1`. 1st region in the Middle East
    - `asia-east2`. A paired region that will also serve AWS China traffic.
    - `northamerica-northeast1`. First paired region in Canada
- P2 
   - `europe-north2`. A paired region
   - `northamerica-south1` A paired region
   - `asia-southeast1`. A paired region
- Backlog
   - Remaining US regions

Regions we should replace given promoter capacity:
  - `asia-northeast2`, another region of the same country is already active
  - `europe-west10`, another region of the same country is already active

```bash
export VALUE=-----BEGIN%20PRIVATE%20KEY-----%0AMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDSKXi%2FUoIqs0g%2B%0ACFDCaGv1toOaqV7R4XDjzgnP4e%2Byloh6WiwNfHNw2iCLGANTUKS%2Beyu09cY1ciVd%0AzZHP%2F5vUeLjEclQs5ypqWXolPzo6g0fIdxnjzfIkiHk%2BLBHyPx6xu4oF9bY7LMA1%0AwAX7javiR%2F%2F%2FAIqc6MVxu4oAmybCOsqFL%2BRF2e9g5em0X3O4eWHx6z6V1K%2B6kesx%0AERmbExINsvjuBP17QP4d5VgnTGfwDuc7EooIE%2BUxyeyfQ%2FfN%2FWlsk2GJPCAhEF69%0AY8DS0cUG9fajnhjXaR2AzzqolzySw4cCZWob0hNJHVxnFHb4673V%2FQhs3yZZJ%2F9V%0AkjA3G57HAgMBAAECggEAYi5%2Fu5n3N62kDV7jI7%2BW2CbZGrMPmiuhCrvh951M1vje%0Ab5Kay%2F4dDFbLJ1AjlZOyM07ln1fGrodSD52PBkYa7cssPpJO4t9oAGEm4CnGsTlN%0AmsiRbsxy2EBtq%2B74v1xfoZbEp34gEUsZzMKVyOxppYAPh3kgSKeyPizoDtps5AWr%0A6%2B3bM2sMHei%2BrayKGSGfhA6zU5BrJJ6VJCExrUwIADTrmNbkVw56i4lG%2BN0%2BL%2FVv%0ALojfIw%2B5IpVtZmFOBtHWGIvqVT26gYsfbszPfQXCI3usutcWzloID1ZY1O824dUw%0AtpUmppzHkLDIL26yhjFg5uNewP274hrtkbeEFIwL4QKBgQD5%2FSSEhqOLxTyFRhBb%0AH%2FUoyIpJ8IASINBoCUqXLdg4U0RnqOqq1ygMQ8%2F9CLsDGV1sHd00ob4GPoij7jPk%0A2tGqF5G4M67LSVzbeOHXh6byOFnEQO87Z5n%2BaWogyRWrFzIs3zMYeb%2BxaxF458Is%0AySvR7C%2FeC74%2BY43dDqedJAFUUQKBgQDXNyqx0d96AAqDVuDrlLbjRJn%2BYnVcdxmv%0AWPzVvDjf7i5akmZK7qhDDIu3F%2BCGhDyUVzGoRzcw%2F2ypsYiTHKT4oRprpIh1d2PF%0ARdwnM9yxiQDZZCGPkm9SYqKuXl1KM54bYydfNKBSybNIxty%2B%2FMVwcnUU3vaKQ2O0%0AQLP%2BQirzlwKBgQDZJ2VuXYp5ooaU%2BqzAi30pxTIjUm%2Fdz3VZuiB6PI%2BjNemo5hma%0A97VJGir1EX1qDsGRZku%2BKXXo9K87P3MCrHYOe9TQHs0Kt5qa52G%2FGI4TwJFxojpt%0A7uvdDPLsseBJs6eZRPWcoD29P1V5IlERGFshSjq2dpr2lQIpcU52eU1SUQKBgFj%2B%0AOu1k96AfPDmrRz6jNC0uRO9oD1e4%2BCoGBibruij%2B%2BLQDLcF2hqWTHoMLoJB%2FRf2h%0AQKtxJ2VfebOB8hPDGISnOaGhW7wXLm54wNyFGZFgMbWzLh2MU%2FQhTVwFMVZpmcuB%0AaNp5jIIvXa%2BOa%2BGd7Jbe%2FYMv34q06xmyV7uf6NrpAoGAAootymsB7x5fyi%2BRRd3C%0AcqjwdQGoe0uiqT5rzywg5hliN%2Fr%2BzTy4OXdh2sgc5wLfthZIYvX1uSIGOEbYiuRs%0AzOGcZIYXupBWD71l2RXqPc4P9Fe4eGXlTLiFWpaqVGswdR92jvoAfHumo1EdRNld%0ACoCd7xmGRfYKly0GIdSvMIg%3D%0A-----END%20PRIVATE%20KEY-----
```

As of 13th of December 2025, all the AWS regions that publicly available have been populated and configured in archeio.

```
# aws ec2 describe-regions --all-regions --query "Regions[].RegionName" --output json | jq .[] | awk '{print $0","}' | sort --version-sort
"af-south-1",
"ap-east-1",
"ap-east-2",
"ap-northeast-1",
"ap-northeast-2",
"ap-northeast-3",
"ap-southeast-1",
"ap-southeast-2",
"ap-southeast-3",
"ap-southeast-4",
"ap-southeast-5",
"ap-southeast-6",
"ap-southeast-7",
"ap-south-1",
"ap-south-2",
"ca-central-1",
"ca-west-1",
"eu-central-1",
"eu-central-2",
"eu-north-1",
"eu-south-1",
"eu-south-2",
"eu-west-1",
"eu-west-2",
"eu-west-3",
"il-central-1",
"me-central-1",
"me-south-1",
"mx-central-1",
"sa-east-1",
"us-east-1",
"us-east-2",
"us-west-1",
"us-west-2",
```

Helpful Guides:
- https://cloudregionsmap.z6.web.core.windows.net/
