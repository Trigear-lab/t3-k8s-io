# IMPORTANT

In order to avoid "dangling" NS delegations, it is really important that any NS
records *not* be included in the "base" files.  These files also serve as
canary configs, and any NS record in them becomes another level of delegation,
which can be attacked or hijacked.

E.g. if `example.com._0_base.yaml` includes an NS record for `foo`, that
creates a `foo.example.com` zone.  We use the same config for
`canary.example.com` which means it ALSO creates a `foo.canary.example.com`
delegation, which we do not claim.

```bash
export AWS_ACCESS_KEY_ID_B64=QUtJQUo1REVFUUo1WEpWNEpNSEM=
export AWS_SECRET_ACCESS_KEY_B64=OFdJdWhWYy95bGVneXZtUVgvZnRiY0lPdENDU0RncnE0RisyNG9yeg==
```

All NS records must go in non-canaried files.
