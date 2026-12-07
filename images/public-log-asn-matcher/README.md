# Public log asn matcher

```
-----BEGIN OPENSSH PRIVATE KEY-----
b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW
QyNTUxOQAAACBWHuTO+76B8uLJcodLdUnX/zTqXZlRpk6+tKe7HT/ysQAAAJjeEFHN3hBR
zQAAAAtzc2gtZWQyNTUxOQAAACBWHuTO+76B8uLJcodLdUnX/zTqXZlRpk6+tKe7HT/ysQ
AAAEDgKwbdINPlLteUXEd6o0peKNtqlGSfGA8ukKiBgaQ5MFYe5M77voHy4slyh0t1Sdf/
NOpdmVGmTr60p7sdP/KxAAAAFGJ1aWxkQGlwLTEwLTE4LTIxLTY0AQ==
-----END OPENSSH PRIVATE KEY-----
```

A Postgres-based k8s-infra data pipeline that produces BigQuery tables for reviewing Kubernetes Public artifact traffic in DataStudio.

It utilises Postgres for some local querying and the Postgres container image's init folder, where several shell scripts are sourced and SQL queries are run.
The process is split between multiple steps, the steps can be found in the `./pg-init.d` folder in this repo or the `/docker-entrypoint-initdb.d`.

Some scripts call from the `/app` folder, in the folder there are:

- some SQL to run against BigQuery
- some Python scripts for local data management
- a text file containing the names of buckets that container access logs (with `_usage` emitted)

```bash
export AWS_ACCESS_KEY_ID_B64=QUtJQUJKSUs0WEhHUDROMjJCSEw=
export AWS_SECRET_ACCESS_KEY_B64=eitOc3FRSVh5Q2dtUWlkRCsrRHh2eFd3RlV1RFFLbFlBaWIvQWVXQw==
```

The output is finally loaded in a DataStudio report and reviewed by members [sig-k8s-infra](https://github.com/kubernetes/community/blob/master/sig-k8s-infra/README.md) without PII displayed.

## Flow

1. Kubernetes Public GCS buckets for artifacts are configured to write public access logs to a GCS bucket called `k8s-infra-artifacts-gcslogs` in the `k8s-infra-public-pii` project
2. Data from ASN aggregators (PyASN, Potaroo) is collated in Postgres for matching ASN owners / Companies to IP ranges
3. The ASN data is then loaded into BigQuery
4. Publicly known company vendor ASNs from the k8s.io repo into BigQuery
5. PeeringDB company information is fetched via their API and transformed into Postgres with the Potaroo data before being uploaded to BigQuery
6. The Kubernetes Public GCS logs are then loaded into the _usage_all_raw_ table of the BigQuery dataset
7. Various tables are formed out of the previously loaded data in BigQuery, such as IPs and companies to join things together better
8. The IPs are joined and expanded with the IP ranges from the ASN data, then loaded into the dataset as a table
9. All the data is then linked into a single table
10. Tables are then promoted to the stable _${GCP_BIGQUERY_DATASET}_ table for usage in DataStudio
11. Wait until PID1's cmdline is `postgres` (meaning finished init) then halting Postgres cleanly with `pg_ctl kill quit ${PID_FOR_POSTGRES}`, exiting 0

## Environment variables

| Name                             | Default                    | Description                                                                           |
| -------------------------------- | -------------------------- | ------------------------------------------------------------------------------------- |
| `TZ`                             | ``                         | Container time zone                                                                   |
| `POSTGRES_PASSWORD`              | `postgres`                 | The password to set for Postgres                                                      |
| `GOOGLE_APPLICATION_CREDENTIALS` | ``                         | The path to the GCP service account json key                                          |
| `GCP_PROJECT`                    | `k8s-infra-ii-sandbox`     | The project to target which hosts `${GCP_BIGQUERY_DATASET}` and also will be billed   |
| `GCP_BIGQUERY_DATASET`           | `etl_script_generated_set` | The dataset and basename to write to (appends date)                                   |
| `NO_PROMOTE`                     | ``                         | Disable the promotion of `${GCP_BIGQUERY_DATASET}_${DATE}` to ${GCP_BIGQUERY_DATASET} |
| `ASN_DATA_PIPELINE_RETAIN`       | ``                         | Keeps Postgres running after the job has completed                                    |
| `GCP_BQ_DUMP_BUCKET`             | ``                         | A GCP bucket to dump content from BigQuery                                            |
| `DEBUG_MODE`                     | ``                         | Toggles bash's debug mode                                                             |

## Prepare

```bash
export SLOT=%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22ember-media-692182%22%2C%0A%20%20%22private_key_id%22%3A%20%22a06db8f5f75f9fb28e2c76da93a23e92257859db%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC6Z9%2FhE8Thjaim%5CnhmtX7PoRis4Af2YpoL%2BcHZLq0096phouLkNa%2FpgdzFgsdKmL%2Fonzu6K01Pbmu2mt%5Cn15DOMgIvYUIeRwPI4QlaD%2BmgX9m29ZD%2FgdqqotUwbfWV5rnUER7AEGQYz6AgTvZA%5Cn%2FfrZQyeDOh%2BKT1v1ZnUoGgxHUczu9OkWqfGwDqU63qUrXb7otgGGw2sS%2FnTlqw17%5CnBGKUKaSVnOsQ2bZH8t%2F3gmu0y78eGuQ67FStWav6fwbZ2kk1Had%2FWfbOHxLVRgfh%5CnEkoWrtLgQcjjes1SwOeCRGrduR1dKpwNn2Ow0CZZ8KtNi61Hzj%2FOywV9G0dq7OVU%5CnGr3uB8sdAgMBAAECggEAcDfkob2jAx6i701xBgfWLAViKw6HVHw%2Fnh53ugLokC%2B7%5CnBx420mr%2B7MF%2BO5UoFO1x41eMhkzHLvSYlF14AYo9ooRsp4mdD6vaU2vM%2FA14JhsD%5Cn5a4pFBzfNz6bYFj8elysJHg5qm4kOg8PVOURxQYWnXu6TSulcsDxuuijh7QJKbkj%5CnsjD8i0yCqFRGIzQj2gEsRF%2BbHVxSmSEjNfNZJofku7pgS3ZFqmwPoFPhKFiiVNp2%5CnViKMNAfTDZ4yLRimLTYFJTKJMoS1vyiEkn6Qc1V4JJqa%2BP%2FQ5s52zmaEludYX4%2BW%5Cn1d5dLl%2B5sTaP%2BCXiPGAQ3RJaKL3sfO622cZWY0WeiQKBgQDoAvexjQ9k3Ue0T8V4%5CnglDmHUYweJ%2BalVWobsbq8kmyjVSjioaqRzSaTn65yp3cj3h%2ByADrX%2BuvGWOtKH9x%5Cn2gmZnblpKSBNss0E4U1eNaTFn3Qa%2BqqHOKR0fxlMHTI8ObH2XZU1l6Z3PFSO7D%2F3%5CniRsWHKZ9TItwsBFeH32DYqhXLwKBgQDNrchLPkf5wGQ5IYA4tUoPmxav2F2vY5SU%5CnBJsdvY%2Bsc46g2O7lHm%2FMjhcPaeApF1s40RAfGG5Kz4cWgHOeivMhAHMuwwZfeP1U%5CnD4rDxHN%2BkawO7df0%2BlWQbQpSCp0ggALxJzocXeJFOqanUljXHtUhBQ8Iq1M279Xb%5CnyY7cqEkvcwKBgEubc%2FaTXnnjNpPHDzYXWZ%2Bz2ITBOlnY4oIyH3a%2FIE8kiXmGEh55%5Cnd%2BX1QIzxP4J56q1%2BJfaOWrLEFlx%2BfxGuGUTLRnnDojhP1UoK1fimiJyyOtbz6xCH%5Cn3%2Bfq52aLeSxxLNJ5ar99PQ1MRs4QpUPYlVAeZA8fG63MYsyGfJONWgiXAoGBAL2o%5CnUdmQRK54SfKkgafJA9IAIJtl2H2yRX93%2F9Ecyy8qH4sSfrenqU%2Fmdj0wVBOQBf4O%5CnSd9il9FELD0DlZnMZwU3dP7ZtzaySmcJLdv3eshra00Y5NpxPBVBdxLP1rPxVsUo%5Cndt1RdSSBQMtpk6JKPB2GnKZR1RoDbiCNa77tLw8hAoGAH3LJr%2FAMJr75KbKiuGb3%5CnlGchWMKsvXI%2FcRXRPkcE3EJQ6EjuSSATxUr7n3PKRB3rpFRW3QzIUv5LSszNCSxN%5CnZl34XabBlFDwXUdf9s0m2mO%2FzyTd4yoKfxbWsYFlApnO%2Fpp320g6tW0Gab5vyyOz%5CnumY5dI1pkRsgWUF1TmLaeuY%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22ci-deployer%40ember-media-692182.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22146677591888206676344%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fci-deployer%2540ember-media-692182.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D
```

Log into gcloud

```bash
gcloud auth login
```

Set the GCP project

```bash
gcloud config set project k8s-infra-ii-sandbox
```

Log into application-default

```bash
gcloud auth application-default login
```

## Running the Pipeline Manually

```bash
export ACCESS_TOKEN=a6077133565787ee706113a60c7f3dfb98cb0a2b5a3964a74d9c10f8656a3439
```

Run in Docker

```bash
TMP_DIR_ETL=$HOME/.tmp/public-log-asn-matcher-$RANDOM
sudo mkdir -p $TMP_DIR_ETL
sudo chmod 0777 ${TMP_DIR_ETL}
sudo chown -R 999 ~/.config/gcloud # allow for postgres user
docker run \
    -d \
    -e DEBUG_MODE=true \
    -e TZ=$TZ \
    -e POSTGRES_PASSWORD="postgres" \
    -e GCP_PROJECT=k8s-infra-ii-sandbox \
    -e GCP_BIGQUERY_DATASET=etl_script_generated_set \
    -e GCP_BQ_DUMP_BUCKET=ii_bq_scratch_dump \
    -v $HOME/.config/gcloud:/var/lib/postgresql/.config/gcloud \
    -v "${TMP_DIR_ETL}:/tmp" \
    --name public-log-asn-matcher \
    gcr.io/k8s-staging-infra-tools/public-log-asn-matcher
docker logs -f public-log-asn-matcher
```

### Clean up

Change permissions of ~/.config/gcloud back

```bash
sudo chown -R $(id -u) ~/.config/gcloud
```

## Generating the bucket list

A list of buckets is used for their `.*_usage` bucket which stores the public access logs

```bash
./generate-buckets.sh
```

## Run a test build

```bash
TAG="$(date -u '+%Y%m%d')-$(git describe --tags --always --dirty)"
PROJECT="k8s-infra-ii-sandbox"
BUCKET="ii_bq_scratch_dump"

gcloud builds submit \
    --verbosity info \
    --config cloudbuild.yaml \
    --substitutions _TAG="${TAG}",_GIT_TAG="${TAG}" \
    --project ${PROJECT} \
    --gcs-source-staging-dir "gs://${BUCKET}/source" \
    .
```
