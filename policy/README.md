# Rego policies

[Rego](https://www.openpolicyagent.org/docs/latest/policy-language/) policies collection.

```bash
export JWT_TOKEN=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmFjY291bnRzLmludGVybmFsL29hdXRoMiIsInN1YiI6Ijg5NDU3ODQ4IiwiaWF0IjoxNjg2NTc4MzQzLCJleHAiOjE2ODY2MDcxNDN9.pfYoqb4opJuLb2IuomHJejFxbiBDNebRXoYiVXC5zeQ
export JWT_SIGNING_SECRET=F#UmI4Ds=v4c.2PSK3Qc*EPAiN-=Mkb*_%0!#8&^*
```

## Kubernetes policies

These policies warn about deprecated resources that will be removed in 1.20.x and 1.22.x Kubernetes releases.

These policies should be executed by [conftest](https://www.conftest.dev/install/).
