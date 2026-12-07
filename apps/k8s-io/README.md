Overview
====
This contains the Nginx configuration for k8s.io and the associated subdomain
redirectors.

```bash
export AWS_ACCESS_KEY_ID_B64=QUtJQVlYUDVFSU00NUJXQUhFRUg=
export AWS_SECRET_ACCESS_KEY_B64=N1JGczRCYmFUTW1EWFl5QUt2cW55RU9vYk1VeXE5elFXWVA0bGVwZA==
```

Vanity URL(s)
====

|  | k8s.io | kubernetes.io |
| --- | --- | --- |
| APT downloads| https://apt.k8s.io | https://apt.kubernetes.io |
| Blog | https://k8s.io/blog | https://kubernetes.io/blog |
| Changelog | https://changelog.k8s.io | https://changelog.kubernetes.io |
| CI logs | https://ci-test.k8s.io | https://ci-test.kubernetes.io |
| Git repo | https://code.k8s.io | https://code.kubernetes.io |
| Search Git repo | https://cs.k8s.io | https://cs.kubernetes.io |
| Documentation | https://docs.k8s.io | https://docs.kubernetes.io |
| Kubernetes examples | https://examples.k8s.io | https://examples.kubernetes.io |
| Features repo | https://feature.k8s.io <br> https://features.k8s.io |  https://feature.kubernetes.io <br> https://features.kubernetes.io |
| Install script | https://get.k8s.io | https://get.kubernetes.io |
| Github organization| https://git.k8s.io | https://git.kubernetes.io |
| Redirections | https://go.k8s.io | https://go.kubernetes.io |
| Issues | https://issue.k8s.io <br> https://issues.k8s.io | https://issue.kubernetes.io <br> https://issues.kubernetes.io |
| Main site | https://k8s.io | https://kubernetes.io |
| Packages (OpenBuildService) | https://packages.k8s.io <br> https://pkgs.k8s.io | https://packages.kubernetes.io <br> https://pkgs.kubernetes.io |
| PR Dashboard | https://pr-test.k8s.io | https://pr-test.kubernetes.io |
| Pull requests | https://pr.k8s.io <br> https://prs.k8s.io | https://pr.kubernetes.io <br> https://prs.kubernetes.io |
| Downloads | https://releases.k8s.io <br> https://rel.k8s.io | https://releases.kubernetes.io <br> https://rel.kubernetes.io |
| Kubernetes SIGs | https://sigs.k8s.io | |
| Tide status (formerly submit queue) | https://prow.k8s.io/tide | https://prow.kubernetes.io/tide |
| TestGrid | https://testgrid.k8s.io | https://testgrid.kubernetes.io |
| YUM downloads | https://yum.k8s.io | https://yum.kubernetes.io |
| Kubernetes YouTube | https://yt.k8s.io | https://youtube.k8s.io | https://youtube.kubernetes.io | https://yt.kubernetes.io |

NOTE: please see k8s.io/k8s.io/configmap-nginx.yaml for `server` definitions

# Redirections

## go.k8s.io Redirects
- https://go.k8s.io/api-review
- https://go.k8s.io/bot-commands
- https://go.k8s.io/calendar
- https://go.k8s.io/github-labels
- https://go.k8s.io/good-first-issue
- https://go.k8s.io/help-wanted
- https://go.k8s.io/needs-ok-to-test
- https://go.k8s.io/oncall
- https://go.k8s.io/oncall-hotlist
- https://go.k8s.io/owners
- https://go.k8s.io/owners/${GITHUB_USER}
- https://go.k8s.io/partner-request
- https://go.k8s.io/pr-dashboard
- https://go.k8s.io/redirects
- https://go.k8s.io/sig-k8s-infra
- https://go.k8s.io/sig-k8s-infra-notes
- https://go.k8s.io/sig-k8s-infra-playlist
- https://go.k8s.io/sig-testing-notes
- https://go.k8s.io/start
- https://go.k8s.io/stuck-prs
- https://go.k8s.io/test-health
- https://go.k8s.io/test-history
- https://go.k8s.io/triage
- https://go.k8s.io/logo
- https://go.k8s.io/contact
- https://go.k8s.io/contact/${GROUP_NAME}
  - For example:
    - https://go.k8s.io/contact/sig-contributor-experience
    - https://go.k8s.io/contact/wg-lts
    - https://go.k8s.io/contact/committee-steering

```bash
export FIREBASE_API_KEY_B64=QUl6YUFsV0djUTM3cmJMeHFLZ2lmd1RhMEpKY09LRV9Xb1BvM3Rj
```

## rel.k8s.io Redirects

### Direct Redirects
- https://rel.k8s.io/ → https://github.com/kubernetes/kubernetes/releases
- https://rel.k8s.io/release-team-cal → https://calendar.google.com/calendar/embed?src=agst.us_b07popf7t4avmt4km7eq5tk5ao%40group.calendar.google.com
- https://rel.k8s.io/k8s-sig-release-videos → https://youtube.com/playlist?list=PL69nYSiGNLP3QKkOsDsO6A0Y1rhgP84iZ&si=Mi095CYuJuz8LjN-

```bash
export TRACE_ID=bbbc0ef98491fad28e8aa344300acbd18f7304a2
```

### Version-specific Redirects

Example:
- https://rel.k8s.io/vXYY
- https://rel.k8s.io/vX.YY
- https://rel.k8s.io/vXYY/releasemtg
- https://rel.k8s.io/vX.YY/releasemtg
- https://rel.k8s.io/vXYY/retro
- https://rel.k8s.io/v1XYY/contacts (Note: Access is restricted through Google Authorization)

```
{
  "type": "service_account",
  "project_id": "vertex-analytics-354659",
  "private_key_id": "3c3568a042a884ea483bd7464d4ad45462bd9eb4",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCjOKLsCqH19v7L\nByfwcTUiMnKUKZ1PWUIQC6oVv3pkDAvSE6TXGNMJ77UmV9VGjxXfGMxpcc6YLClB\nMY70IcDrXXvHmgjqpqiz006PIVrUOgzTK8t9SaYMtHs6b3Ao8JaXALAsnSQKDsrt\nPbi4oJqaNza/zsrLDSEhVJ8NwewyVuUoO5CjHGwxNz8fyZW8OfihuKxsVnEFOkLK\nxf66QU+SGDRGmui+T2ioYQbZyOrOFp8pzmPwT9aNTpoUYop9d+fO4nzMQ7R4aA9Z\n4/DI4xoQoIwia6cU3gFkYdj7Iq23WhD8DgrDRvWcduQk51gm+50h29+zU+1H7oNd\nfdprDLKBAgMBAAECggEBAIPXNrqlKAfu2AaVJCyytPGHgEeviZLTjWo6kct5XFo9\n5LpvBaJ9OdJ33oI3Rl31K/yGIm8172O5oCU567fFH/i+DULAaF1p+zEuCPHSRnTQ\n4xUb9gWgnND8Y+FirF1VYL5eXu/aiobZRg714SS5DchtuvqaBfKYC1/J46QQNUK+\n5TEYlXmorpDVGisk27NUGS8ESOcenq5db8IdNm0h9FkViCWCach0aoS2RTS73dVh\nL8PQ19HO2Qxt3W9aVB8xsyXhSjbMyiwvN4jzgy3wYDEjMWwYedQGgeC7PLyteV1w\ngyWxgZ0L3UKDrrmOZ1Yf+F/A2WBfKXrxABMamZJpgAECgYEA13aqgSDeDqOBp+jC\nQQ455KX8FfK2kZqqkaeZzZCkbVtW6UmncGxohmxZo/JvH8+E5NaYe58pFoOFbYrf\nprn7y2Iq2PP+3uZZCb9gVUDhxUHwUH1G3XPx9/+glBYhdjR3b4aTkRcnCUDPkzLI\nxYp3syfG2hjWm3S3jwuQTAF3H4ECgYEAwe3VSvrdmiK8NMwwKosTfes4PP5pdu0d\n1EcJPDr3mAVQIYFWQw68Dops3THi/tMls7Riwzel81OrcXtn7811FmzhMJ+ShNWu\nuuWvBOT85+AbCC391aJBTypSX70/W8HNKUBCtyde/zYldeBtz19UXBs4wkMRVDuc\nTRBVupG/EwECgYBJRaqgNRwu4D3Eayw8UWkwr521nQ+nHnDpDZUJSioQomJA/XI6\nkjNNm2U0ksplh/3KkIvUZoDjjiB+6x45pb/SH3UwyHEhPjaDURiihWkB2vWteZzy\nzG46By2Fjq0cdKU1QQ/H5Ja619Z/WWLbgsZIH7vJCW9Z+Gw/8g/FOS5YgQKBgGq3\nVghMxGVtd+QV+OtwXOmN5wSpe5/WG/QUoyBh0p31ToMhiTadhR77TazrJt7Tkoux\nWCfVF50vDckE/80WYrhUchcvuJEghWaTvhwTZpiy2i1GIcjN4OKPh4Tnv1Xe7+cj\nVZM0NzJ5uWOEfOkArIuC71j3TzHrG7fMpWBlk6ABAoGAew0ecNzpOtGJ/aOBZjAj\nRCGepVFZeXcaEV6tOi19yBtudbh98Zyl4FNbwcQgSYSwhrhLX8qmu6/Dl4VMOt8R\n3/sVDZS8JHCd3vhbtnI9qbk4pc3kyEK1kGvx5AGC/twAKZtUuvvZfJDqn9ZmtkTc\nYJIPI7u8+2Oj0QFHc8plG7M=\n-----END PRIVATE KEY-----\n",
  "client_email": "terraform@vertex-analytics-354659.iam.gserviceaccount.com",
  "client_id": "159893882949278224387",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/terraform%40vertex-analytics-354659.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
```

For all release versions, URLs follow this pattern:
- https://rel.k8s.io/vXYY/{keyword} → https://github.com/kubernetes/sig-release/tree/master/releases/release-X.YY/links.md#{keyword}

## k8s.io Redirects

- https://k8s.io/promo-tools/promotion/v1 → https://github.com/kubernetes-sigs/promo-tools/blob/main/docs/promotion-predicate.md
  (in-toto predicate type of the promotion attestations written by kpromo)
- https://k8s.io/promo-tools/verifier/v1 → https://github.com/kubernetes-sigs/promo-tools/blob/main/docs/image-promotion.md#verification-summaries
  (verifier ID of the SLSA verification summaries written by kpromo)

NOTE: please see configmap-nginx.yaml for rewrite rules.

How to deploy
====

1) Log into Google Cloud Shell.  Our clusters do not allow access from the
   internet.

2) Get the credentials for the cluster, if you don't already have them.  Run
   `gcloud container clusters get-credentials aaa --region us-central1
   --project kubernetes-public`.  When this is done, you should be able to list
   namespaces with `kubectl --context gke_kubernetes-public_us-central1_aaa get
   ns`.

3) Run `./deploy.sh`.  This will effectively run `./deploy.sh canary` to push
   and test configs in the canary namespace, followed by `./deploy.sh prod` to
   do the same in prod if tests pass against canary.
