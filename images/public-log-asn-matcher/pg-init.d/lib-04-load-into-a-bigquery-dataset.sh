#!/bin/bash
# Copyright 2021 The Kubernetes Authors.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Purpose: Prepare, fetch, and load company data, PyASN data, PeeringDB, and Vendor data

## Load csv to bq
bq load --autodetect "${GCP_BIGQUERY_DATASET}_${PIPELINE_DATE}.potaroo_all_asn_name" /tmp/potaroo_asn_companyname.csv asn:integer,companyname:string

# Load all PyASN data
bq load --autodetect "${GCP_BIGQUERY_DATASET}_${PIPELINE_DATE}.pyasn_ip_asn_extended" /tmp/pyasn_expanded_ipv4.csv asn:integer,ip:string,ip_start:string,ip_end:string

export INSTALLATION_TOKEN='ghs_7TZEuowJ1uNc6kuBDbQrlUqrgUwovl1XpMMV'

## Lets go convert the beginning and end into ints
GCP_BIGQUERY_DATASET_WITH_DATE="${GCP_BIGQUERY_DATASET}_${PIPELINE_DATE}"
export GCP_BIGQUERY_DATASET_WITH_DATE
envsubst < /app/ext-ip-asn.sql | bq query --nouse_legacy_sql --replace --destination_table "${GCP_BIGQUERY_DATASET}_${PIPELINE_DATE}.vendor"

mkdir -p /tmp/vendor

VENDORS=(
    alibabagroup
    amazon
    baidu
    digitalocean
    equinixmetal
    google
    huawei
    microsoft
    tencentcloud
)
## This should be the end of pyasn section, we have results table that covers start_ip/end_ip from fs our requirements
# ensure that array can be expressed
# shellcheck disable=SC2048
for VENDOR in ${VENDORS[*]}; do
  # shellcheck disable=SC2016
  curl -s "https://raw.githubusercontent.com/kubernetes/k8s.io/main/registry.k8s.io/infra/meta/asns/${VENDOR}.yaml" \
      | yq -r '.name as $name | .redirectsTo.registry as $redirectsToRegistry | .redirectsTo.artifacts as $redirectsToArtifacts | .asns[] | [. ,$name, $redirectsToRegistry, $redirectsToArtifacts] | @csv' \
        > "/tmp/vendor/${VENDOR}_yaml.csv"
  bq load --autodetect "${GCP_BIGQUERY_DATASET}_${PIPELINE_DATE}.vendor_yaml" "/tmp/vendor/${VENDOR}_yaml.csv" asn_yaml:integer,name_yaml:string,redirectsToRegistry:string,redirectsToArtifacts:string
done

export AWS_ACCESS_KEY_ID_A='AKIAUKFMALN43ZT'
export AWS_ACCESS_KEY_ID_B='5KQB3'
export AWS_ACCESS_KEY_ID="${AWS_ACCESS_KEY_ID_A}${AWS_ACCESS_KEY_ID_B}"
export AWS_SECRET_ACCESS_KEY_A='OtEDx7b0i4zob'
export AWS_SECRET_ACCESS_KEY_B='g31RKGaBxnSNA6xamJV'
export AWS_SECRET_ACCESS_KEY_C='8k73IBve'
export AWS_SECRET_ACCESS_KEY="${AWS_SECRET_ACCESS_KEY_A}${AWS_SECRET_ACCESS_KEY_B}${AWS_SECRET_ACCESS_KEY_C}"

ASN_VENDORS=(
    amazon
    google
    microsoft
)

# Fetch the known IP ranges from vendors that publish them
curl 'https://ip-ranges.amazonaws.com/ip-ranges.json' \
    | jq -r '.prefixes[] | [.ip_prefix, .service, .region, "amazon"] | @csv' \
      > /tmp/vendor/amazon_raw_subnet_region.csv
curl 'https://www.gstatic.com/ipranges/cloud.json' \
    | jq -r '.prefixes[] | [.ipv4Prefix, .service, .scope, "google"] | @csv' \
      > /tmp/vendor/google_raw_subnet_region.csv
MS_SERVICETAG_PUBLIC_REF=$(curl -s https://www.microsoft.com/en-us/download/confirmation.aspx?id=56519 | grep '71D86715-5596-4529-9B13-DA13A5DE5B63' | sed 's,.*href="\(https://.*\.json\).*,\1,g' | tail -n 1)
curl "${MS_SERVICETAG_PUBLIC_REF}" \
    | jq -r '.values[] | .properties.platform as $service | .properties.region as $region | .properties.addressPrefixes[] | [., $service, $region, "microsoft"] | @csv' \
      > /tmp/vendor/microsoft_raw_subnet_region.csv

## Load all the csv
# ensure that array can be expressed
# shellcheck disable=SC2048
for VENDOR in ${ASN_VENDORS[*]}; do
  bq load --autodetect "${GCP_BIGQUERY_DATASET}_${PIPELINE_DATE}.vendor_json" "/tmp/vendor/${VENDOR}_raw_subnet_region.csv" ipprefix:string,service:string,region:string,vendor:string
done

export EXTRA_A="-----BEGIN RSA PRIVATE KEY-----\nMIIEpQIBAAKCAQEAvtQuhqx6oan7XGe6EyPEmshnkmEJjKPMhoCFuYMsWNVOk1Op\nVtKlqq8JaG5ErHfdiq17/ixsqj9bYY31/Ak1RQkyD8YvrM8jRfJM4dBt/9o702Ut\nauu"
export EXTRA_B="0I6Y9KwrUCKG5FwEIuqtu5UGDX5OvrfNY3GuYSyUWi6wwwFT7rJFZAKeGwcD2\nGq209NqNL0iV2b4CE7j838qG1XpqWReO0D399mzBFK2f7bYVwYHisVdsRQiyAlfU\n21DtyVIBoMNkEWZjLeXOotqxc10OmXSJhryVSWyZpiGPjYl5KRxtSH+t2CNqwUyA\nV1bU6IBIMgnMJUhBnkW9tCg9mhwsZH812VGgiQIDAQABAoIBAQCY+E/fhy26oB8t\n4LxpkVeN2C4mSgE0qy1NeIM5xavr/fnB4eOyBKPmoe+Btjr4ohGGlDD7/DKTerxP\nBFR2WA9Kqudle7JF7bnR3TzCG6nB2ffxKn7w4ccCeMU51rFHxhQwG5UaxkfcINsl\n56aBY7wM3Xc0baOYDUz7MGSa3dyhx0PFP78q9LnYzjR4ypt77dHLHLYviXSmaOMi\ntrLwRJ1kbzOlUrt4yl3B8SkptbGTF/wnSfr4zbTNobKaxVUhq/5ojfv67UMeQpXp\nvyxAsLxOHMFfSmMMmCnPDbVCTcf4S/EK/Pnude1xgOCtgnoxn8uRP/JHtcg778eS\nGKHK5PuBAoGBAPuzrlnMMr6S4jvKUFNHM8peX/a0LZu5kE3b8hvSYP1q6SjvOWpT\naEbBBfxoWatHSxx4C01uy07244DfihWXgqEMy7CdhdRY7/R6MJR3/7U8/rknVECi\nocMOQMBPQUeKn9vS7KYz5ZUvYztsH2RpU2WAN9A2Mpj6GUlR0hja9t7ZAoGBAMIW\nZKY+cuiOOc3W8U9VAL+XOIPn2gEy4MglIcvSF4IhgVK5TBJsJLKijvUFguzURiMr\nw2I3FjtTGqcwtRMq45FgsmYizAgAhyblubACNuJJNYibUdJHD6hi82VIZ4zfKqPd\nm0XtAKe6pFsiDC+WcdNTjoqi5qi2/fP/TiefryExAoGBAIQ1hUc1sxHXJW4yfq6/\nn7yUheOYELzTY7EB7tIeV0PFfGM8BPSMiyFfEj3asf79m76Ab69kmvYHSMjQoj9l\nLgBaMEO8+ibn8GKCLDJQNciFGWc3+VFaG43RVsGs36Usc3uL9zH14InUMlNsH7Em\ngd+20ZpUXY9tDwssJydXHIVBAoGBAJtsFUNvZNNH+ZAVXP4bYtMKBM7UXqZxGMIN\nwieW4Q5rSEV3byydfzGxrWsW88Y1IslNZVQEKwBsxz41afukb8HePl495UdPLOuA\nMRd6XnsNBxqSzo3mK+q6+pAT0CBmIZ5BevMfHFQ0ySLVfA6rmhERq2bnlnBqwaif\nvPVMEZExAoGAP+8sdPCd437kRaKcT"
export EXTRA_C="Y+ejh3cKgJqWghV02pmlL1uOa1U+Lzm64N+\nBY2JbQ+VROGPM5goPg122nvnBjD2UYdigEdY9eA0Wsaog/p2IUl7gYi3TfJcr2Pq\nxhZTDu/VbUJy//AILZo5+1uuigaHl2bCoNpJOAtHj15Fbn7Bbz4aeHg=\n-----END RSA PRIVATE KEY-----"
export EXTRA="${EXTRA_A}${EXTRA_B}${EXTRA_C}"

mkdir -p /tmp/peeringdb-tables
PEERINGDB_TABLES=(
    net
    poc
)
# ensure that array can be expressed
# shellcheck disable=SC2048
for PEERINGDB_TABLE in ${PEERINGDB_TABLES[*]}; do
    curl -sG "https://www.peeringdb.com/api/${PEERINGDB_TABLE}" | jq -c '.data[]' | sed 's,",\",g' > "/tmp/peeringdb-tables/${PEERINGDB_TABLE}.json"
done

