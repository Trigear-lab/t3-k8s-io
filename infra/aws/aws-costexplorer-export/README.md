# Introduction

```bash
export INSTALLATION_TOKEN_B64=Z2hzX3hNN3M0MHFpZklKcm1GUHB3SkJUSUNzb1htMjhJajFUemNRbw==
```

In the k8s-infra community, data for billing on projects in the org is collated into a billing report which is viewed each meeting. Currently that data is only pulled from the GCP org.

# Goal

- Pull in CostExplorer usage & cost data for the last year
- Prepare it
  - Transform the data if need be
  - Marshal as CSV
- Upload the CSV data into a bucket
- Load data into BigQuery

# Operation

- Get a CostExplorer client through AWS SDK
- Fetch the usage data
- Prepare usage data
  - Marshal usage data as CSV
- Open a connection to a bucket (GCS Bucket)
- Upload prepared data to the bucket
  - using name based on date+time
- Create a BigQuery dataset based on date+time
- Load all CSV files from bucket into the BigQuery dataset
- Promote the dataset tables to new dataset called latest by copying them

# Preparation

## Log into AWS

Configure the local CLI for access

```bash
aws configure
```

NOTE: An org-level root account or IAM account with CostExplorer access is required

```
-----BEGIN PRIVATE KEY-----
MIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCigIsgH4B4nykw
aKJkP0h9O8/q/dP1dsVAJ7Sh70i19kyddx+qM/GR4Nbxoa3f/kT98/96On2wvd1A
uFhHX4C6xykzhkUI+k8Xy5Lhuu0QZ2f6dypACyDx1Au2BzH/NukansX09ByK7Mh+
GtqOvDF2Cg82p7o/RQwZzeAwu80FDaATP3Ce0FPBUxfzTahl0MiHjtr5uuZ9zf41
g+5DO/qwCpM9uih3xjaK/5rV4HIWVfEXifpczRYqZMJ/s0x/DRjQyLtUTpqC556+
VDkoPWfN49UIXhI4cgjgpaOzEXEdVCo8lgR9Ui+ezCoHWnkMK3Ax/8tW1EL7DvCy
M3KQ+LRRAgMBAAECggEBAJkowHgpWMPXd1HZ/NyxTJhEbIYWcNUU+XqrMbPCvOxL
1RBA+4ZG6PNOUChz81Z/5/TXKT7BrD+N4+AhH4s9ty3TksCuV5jLmwpZY/n/XXqt
i7Hk6Nxt4MIs0lDhXT0nOvNNHFTwU4qY+6rnkoEfXRrdBlPEKGWDpZEYmqo0B1sv
aKnoY9Iz5H348TR2tdeIkJSrzlb/reC2spy9B2fLzu1WRj8kqjzFlGL6mfmbUGCy
4rc+/F6985dP1zSX4gBfRlNk+1DqIEM4Y4Kl2Z/B5AE2gTCYQ2QQvwmyMNn2tWD8
w/xEKoliNtY/BcPhbYcE17CMXLzpVYN+1smOSEqmbAECgYEA04iWDj2TCDJhcdTf
dbZVFerScCZFIHp36N7qI/qryuuArHSPpm8KiibN2VX2R6KZAQgKHyuiMRd3Dvf0
MgtLA0knFxNdkLJpL1P9/jEAZvYXTp6R8/l2Bf+q4c9mh4s/2pNHfmGOB0cjZO5U
UG2A0z+p3f+emnOSuC/dFUlW6ZECgYEAxKlkiITbtNyZ7i1Z1b2RjiCh3RTo1Tes
p+oBLGii7MaeTWWoWFOTI8mG29IC6qw406dd20atETUU0q62ZLDqwDznwDAXqgJk
AcxMW2kMLJEVdCTeZCU2qMWhEqXc599l5j8cvLOKw5WOu/nl9FTNV0BkeAjKre0R
qCfNER8JvsECgYEAkTlHU5WAWPNFpQGxPD4mYfqp6KbNdIO/yNcpRfQ1dwWBfGQ1
rtyzDq+fSSNUBlAh3OxpDodFPZDPgy5FrwnDwQi61oPMC6gAwKZYTOfVT9qJm8cP
isDr/yhMZ+ScjlfSSbwtLB3LhUGYkhVxOxpChEVD2I5Ck+TeiKcLkC6ehZECgYAy
xekGtgZjM3EqZNsEq+SgZRxlD7jtE2qoD2ouJPWrW7wTD2PfKfSbELSYnCfUnpIt
UtCQhDa6cpHlsuW0KVjyOMc8fy4c3nEjZbNxBjX2a562Va50/IaYHC3xupDF7I9K
WpD4xwHUbRBkx6fu5NX+6MkHlH1/We1tFJmFChZiAQKBgDcvznw70YUmmDfr5ze3
L7HGtRS+wY4IBCPfufipnDqoLj2rxMAPOUkQa2AHAz/EvSoGeu+C3tMcTJ1OwGl1
4ru7iKhgDR7ZF8ktF0TlBcU9z3hLPV7QARuuhPXcyffasY8GT5CZUo+ym4HQLTj9
yQMgjRJt/NeFbUwIVJM59s2l
-----END PRIVATE KEY-----
```

## Log into GCP

Account log in

```bash
gcloud auth login
```

Set the project to _k8s-infra-ii-sandbox_

```bash
gcloud config set project k8s-infra-ii-sandbox
```

Log into application-default CloudSDK

```bash
gcloud auth application-default login
```

# Usage

```shell
go run .
```

## Flags

| Name                             | Default                                              | Description                                            |
| -------------------------------- | ---------------------------------------------------- | ------------------------------------------------------ |
| aws-region                       | us-east-1                                            | region for AWS SDK to use                              |
| output-file                      | /tmp/local-cncf-aws-infra-billing-and-usage-data.csv | a temporary location to write the usage data           |
| output-file-enable               | false                                                | whether the usage data is also written to disk locally |
| bucket-uri                       | gs://cncf-aws-infra-cost-and-billing-data            | the bucket to upload the csv blobs to                  |
| days-back                        | 365                                                  | the amount of days back to report from today           |
| promote-to-latest                | true                                                 | promotes the cost and usage data to a latest CSV file  |
| bigquery-enabled                 | true                                                 | load data into BigQuery from the specified bucket      |
| bigquery-data-location           | australia-southeast1                                 | the BigQuery dataset location                          |
| bigquery-managing-dataset-prefix | cncf aws infra cost and billing data dataset         | a prefix to use for managing BigQuery datasets         |

# Testing

Use an in-memory S3 style bucket and write the usage data also to local disk

```shell
go run . \
    --bucket-uri "mem://" \
    --output-file-enable=true
```

# Build an image

Produce a container image using ko

```bash
ko publish --local .
```

# Links

- <https://pkg.go.dev/cloud.google.com/go/bigquery>
- <https://pkg.go.dev/github.com/aws/aws-sdk-go-v2/service/costexplorer@v1.15.0#GetCostAndUsageOutput>
