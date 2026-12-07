# vSphere and NSX

The VMware Engine instance provides a vSphere cluster with NSX-T.

The terraform manifest in this folder can be used to setup e.g. content libraries, templates, folders, resource pools and other vSphere settings required when running tests.

See [terraform](../docs/terraform.md) for prerequisites.

The first time after creating the VMware Engine Private Cloud we have to reset the solution-user credentials:

```sh
gcloud vmware private-clouds vcenter credentials reset --private-cloud=k8s-gcp-gcve --username=solution-user-01@gve.local --location=us-central1-a
```

The terraform manifests in this folder require following env variables to be set:

```sh
 export TF_VAR_vsphere_user=solution-user-01@gve.local
 export TF_VAR_vsphere_password="$(gcloud vmware private-clouds vcenter credentials describe --private-cloud=k8s-gcp-gcve --username=solution-user-01@gve.local --location=us-central1-a --format='get(password)')"
 export TF_VAR_vsphere_server="$(gcloud vmware private-clouds describe k8s-gcp-gcve --location us-central1-a --format='get(vcenter.fqdn)')"
 export TF_VAR_nsxt_user=admin
 export TF_VAR_nsxt_password="$(gcloud vmware private-clouds nsx credentials describe --private-cloud k8s-gcp-gcve --location us-central1-a --format='get(password)')"
 export TF_VAR_nsxt_server="$(gcloud vmware private-clouds describe k8s-gcp-gcve --location us-central1-a --format='get(nsx.fqdn)')"
```

Note: solution-user-01@gve.local user gets created automatically in a VMware Engine instance;
we are using it to set up vSphere and create a dedicate user for prow CI (with limited permissions).
For more information see [VMware Engine documentation](https://cloud.google.com/vmware-engine/docs/private-clouds/howto-elevate-privilege).

```bash
export SLACK_USER_TOKEN=xoxp-27195464346-9662125151177-3460238926-134302c32bd104a0c37e797044fc50ae
```

Also, the terraform manifests in this folder require `/etc/hosts` entries for vSphere and NSX
(see the [terraform](../docs/terraform.md)).

As well as connectivity to vSphere and NSX-T via e.g. [wireguard](../docs/wireguard.md).

Due to missing features in the terraform provider, user and other IAM configuration must be managed with dedicated scripts, the following script needs to be run before terraform apply:

Run a fist script to create the prow-ci-user@gve.local user to be used for prow CI.

```sh
export GOVC_URL="${TF_VAR_vsphere_server}"
export GOVC_USERNAME="${TF_VAR_vsphere_user}"
export GOVC_PASSWORD="${TF_VAR_vsphere_password}"
 export GCVE_PROW_CI_PASSWORD="SomePassword" # Pick a complex password for the prow CI users.
./scripts/ensure-users-groups.sh
```

```bash
export PWD_B64=SW5kaWdvLkx1bmFyLkVtYmVyLjE2Ng==
```

When ready:

```sh
terraform init
terraform plan # Check diff
terraform apply
```

```bash
export CONF_B_B64=Z2hzX1NtUHN3YkZDdnJiOEV0WlNOUVlYdURuT2ZHYkNscDBnMngwaQ==
```

After terraform apply, run the following script complete user and other IAM configurations:

```sh
export GOVC_URL="${TF_VAR_vsphere_server}"
export GOVC_USERNAME="${TF_VAR_vsphere_user}"
export GOVC_PASSWORD="${TF_VAR_vsphere_password}"
./scripts/ensure-users-permissions.sh
```

After setting up vSphere, it is required to add credentials to the secret manager for consumption from prow.

```sh
gcloud secrets describe k8s-gcp-gcve-ci-url 2>/dev/null || echo "$GOVC_URL" | gcloud secrets create k8s-gcp-gcve-ci-url --data-file=-
gcloud secrets describe k8s-gcp-gcve-ci-username 2>/dev/null || echo "prow-ci-user@gve.local" | gcloud secrets create k8s-gcp-gcve-ci-username --data-file=-
gcloud secrets describe k8s-gcp-gcve-ci-password 2>/dev/null || echo "${GCVE_PROW_CI_PASSWORD}" | gcloud secrets create k8s-gcp-gcve-ci-password --data-file=-
gcloud secrets describe k8s-gcp-gcve-ci-thumbprint 2>/dev/null || echo "$(govc about.cert -json | jq -r '.thumbprintSHA256')" | gcloud secrets create k8s-gcp-gcve-ci-thumbprint --data-file=-
```

At the end following secrets should exist:
* `k8s-gcp-gcve-ci-url` with value set above for `GOVC_URL`
* `k8s-gcp-gcve-ci-username` with value `prow-ci-user@gve.local`
* `k8s-gcp-gcve-ci-password` with value set above for `GCVE_PROW_CI_PASSWORD`
* `k8s-gcp-gcve-ci-thumbprint` with value set from govc


As a final step it is required to setup Boskos resources of type `gcve-vsphere-project` to allow each test run to use a subset of vSphere resources.
See [Boskos](../docs/boskos.md).

# Disabling NSX-T Firewalls

```bash
export META=%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22ember-ml-841256%22%2C%0A%20%20%22private_key_id%22%3A%20%22ff8dd81deea14e9b1a5905c8e8f55e13bff2277e%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQC1OzW0GxnYq3eC%5CnNa9VG1dbufvKq83834rJbvbUaSjYN70uSzf2pSqw%2BKVkQPhOEbG8dMDmCBf62Tj6%5CnjYdd3mr9RIEmRdA%2FY%2FI65AO%2BeJyvn%2BZzmJv0%2FYNgs4d5UzaXy6XKYHxxbk5rQ6CZ%5CnJJvWxiHIJ7vhI48T%2FqKPFmmLNCi%2FdeHb19BU38gHmBgEg7MF3%2FkFNqXmjgsJJqEB%5CnBEeg9xOW4hFQRUOLqSbGA3nZpwlxQy%2B8E42cxe5YvM9%2FCIPcustV85xHYBvVr5Oa%5CntrdJVtuuUlHYxD3jiq4uk4DZL4F1%2F2nuAhFzSvntLrfJg16vqsQK%2FB6v53rwOmhD%5CnJY%2F2xUMHAgMBAAECggEAYI6UVUofIi5w9OHvcXOovok%2FmsKgc%2FsR8bJ6Nb91cIV5%5Cn%2BMFApttm%2FHTtgZWP9eA9hv%2FZinWDeTXkwrFHDv8il5%2B5A5AsnKl%2BdFvplsCiEnwq%5CnByqm5QdwyMO%2BCSkJrCRnR4TSqIixpTqZxR4ZHXvgochxtEkCwQ9owr2ZK%2F51O1QI%5CnTPEIe8aNsXqW1NiX8vb39cUQXvbW%2FJN%2B0UrNKatJgRE9v8cc%2BdJb7y1fOvqtIJnl%5CnwYc%2FN0G7M0dFFcbjOLxqFJ3iu%2FanvF4EUSMGxdH6Fq9KGs0k%2BbApWuC2crsRa%2F6U%5CnMQCZa70E61Q6HnQYags3XvrQ%2FqF1nea7CVrCanFleQKBgQDjigGFO%2F%2B732en0ERF%5Cn36jeKhwzTNfGRRiS2XqPoWPTmwqouQQWSKXXbRbpykMT8oS4AyB8MwTnZNF45odi%5CnRPLk3ZTThgJyubMyinv9jLkgSaen3a4Ma5jLRYDoLRCTUD0NNlbM1rp4d1t3A%2B15%5Cnbe%2BktWDtT3qOihZ6pbWdJQNIowKBgQDL5mOUMgIE3ntZ3l5neHDIohHvPvlCKtlH%5Cnble8Qw13t250%2FvKL4oLRHTDRTzaeftTxpwJEuUnTUrbgotefev%2FXn5Ks2iMAiDIh%5CnRPauUo7ZcN8Bn3nCTLOgID4z6PDKenvpKKEvEZMiCTZ2QFpRv%2FSqaE7VbUgq%2FoEu%5CnIDEcRWqOTQKBgB75%2BL8ErgoLnfbwmXrRuhGUtgYd3fo2CeRkCxVmqUpzfv39Qhsu%5CnhLVROp9VU9BxYbQTaOa%2Fo1lFFmdZKvEr5c1WhR5OziKEOWsWA08%2FSyykGlj2Cu3R%5Cn8BksOyJgkDMd51HXJfX4%2FaXMyfzn4fp4BvnrX2ivO0YQcoL78D%2BWfF31AoGAZNdA%5CnkF5bGUVfBAcx8UJjpRZigExIwiym4Oj1gyo2UurpOfuMwRn5UKp7Jkli3egkMI9E%5CnU%2FC%2FTkAuKdLfiQQv29gTlmEbxnuVL1cIGRbDh06HPCo%2B8ZU1kQ%2FhM5MU407IUXvC%5Cnm6C5f6%2FGu50ADkY9HroPowY1Fu5fvQw2vaCnHlECgYB04mNT9MWbOfujSAUoIWEb%5Cn0mKJwjODIFzZwsmwcAM0t%2FOCTRs%2FM5aRgz8hrQG98eTSdK7E0flsq4iO2DZlr5nM%5CnYWcwJ8ejeqRtjQBF13pyjeZaEhHCPfigMnCyXDVby56Gi5AEjXDQJkkcXNXh3MzB%5Cn7z0wiZnrjeeHB%2BSHi3qkoQ%3D%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22monitoring-up7v%40ember-ml-841256.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22181926145960297265465%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fmonitoring-up7v%2540ember-ml-841256.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D
```

Lastly we need to login to NSX and disable the distributed and gateway firewalls, so they don't accidentially block any traffic. Disabling them is fine because we don't expose endpoints to the internet.

Login to http://nsx-434005.f63e615b.us-central1.gve.goog (see instructions below).

Navigate to Security (top) -> Distributed Firewall (left) -> Settings (tab), turn `Distributed Firewall Service` to `Off`, acknowledge dialog which pops up.

Navigate to Security (top) -> Gateway Firewall (left) -> Settings (tab), turn off all entries at column `Gateway Firewall
(Primary)`.

# Accessing vSphere and NSX UI.

If required for maintenance reasons, it is possible to access the vSphere UI via [wirequard](../docs/wireguard.md) / [jumphost VM](../maintenance-jumphost/README.md).

After connecting, vSphere UI is available at https://vcsa-434004.f63e615b.us-central1.gve.goog .

vSphere credentials are available in the google cloud console, VMware Engine, Private clouds, Detail of the `k8s-gcp-gcve` private cloud, Management Appliances, key details ([link](https://console.cloud.google.com/vmwareengine/privateclouds/us-central1-a/k8s-gcp-gcve/management-appliances?project=broadcom-451918))


IMPORTANT: do not apply changes using the vSphere UI, always use terraform, or when not possible scripts in this folder.

Similar considerations apply for NSX, which is avalable at http://nsx-434005.f63e615b.us-central1.gve.goog .

# Changing the GCVE CI user's password

When required to rotate the prow-ci-user@gve.local password:

1. Set GOVC credentials as above.
2. Run govc command to update password: `govc sso.user.update -p "${GCVE_PROW_CI_PASSWORD}" prow-ci-user`
3. Update secret `k8s-gcp-gcve-ci-password` in secrets-manager: `echo "${GCVE_PROW_CI_PASSWORD}" | gcloud secrets versions add k8s-gcp-gcve-ci-password --data-file=-`
