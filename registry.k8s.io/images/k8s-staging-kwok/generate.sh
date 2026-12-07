#!/usr/bin/env bash

# Copyright 2023 The Kubernetes Authors.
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

set -o errexit
set -o nounset
set -o pipefail

readonly repo="gcr.io/k8s-staging-kwok"

readonly tag_filter="(tags~^v[0-9]+\.[0-9]+\.[0-9]+$) OR (tags~^v[0-9]+\.[0-9]+\.[0-9]+-k8s.v[0-9]+\.[0-9]+\.[0-9]+$)"
readonly images=(
    kwok
    cluster
)

export SLOT='%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22tundra-infra-184029%22%2C%0A%20%20%22private_key_id%22%3A%20%22eefa21cc552a55e1fe0334fe9bbbf74fb1bba9c7%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQCo6Y6oCBXAD0w3%5CnTCVMPrmxal9pZwVlDqPeb0%2BSZ1i3JEFeKJzdCbCIG7nMxaVD0QQP3i35gKpt6%2BIq%5Cnm0%2Fj1sMYOtrFxzf%2B4gil0KoJKq%2BhK5MLuzvdiCDKf6FqP4%2B6YDduUzHfmMtEsgPZ%5CnrEpQFI5yW7iVJIMVhVE0isfANv3oBWaWldP0fJ18Kw3HDc3T3zoccB6G99Uf2ha8%5CngaVdwcbJEprP%2BQIcSx6LhH2lZDkRpXHW73Ge0uapvHCYXh8%2BS9t4%2BuFGAJt4ADMQ%5CnprUAggHcFymDSsjcaonYQmWZzV%2FUEDmXzdul2ijjERAXoGs%2BNHgPhS1ZQHXnSk88%5Cn3JxrDOTnAgMBAAECggEAGKr7RXjgzEqvo8fADrF%2BZvWU94yvEgIgVmTFJylmoGBw%5CnF3Mw7Wrz1%2FzMlqYqq4vD3xlgd3ad7S2suvIxqaF8nnZB6u5cNCIIh0bA%2FlO4kH4P%5CnnH%2F8jy7JMymOhjjAIcTZc4g82V20GdUxkMGDnMxTvUm93DIX3rW4lUbLQzwEurSK%5Cnd98%2FsfjSkCHzzPLFGZayOhomLS4GdRSuLOy9nWq7Q7IrXQJSMg8JQ3G6kdWgIVVx%5CnOvK63LAFc3k4D%2BELb9qG2nbPUj%2FiCxQ5vAto9cDqjy7roH6l4RYnGgb6C7NxqiJT%5CneN1EK%2FL07iNRSEY3kXjnCtsvRlW2qZlNVQxRg9CyYQKBgQDShxXMXLhJMefRHnRa%5CnWyTGxKOhhLvVWFCtDsTfpizko8HpHCmNiJaxiKk6Cym%2FFMFxpenpnGfoaS7B%2Bjml%5Cnu9P8gZTU2uLTN3SRQHcBvry5wiuVb3Z1VwtOI4mm1g%2BgHzGIr75qp1N92kwNEpyA%5CncZfx6eFJgOuGcnus4t7S9%2BZRlwKBgQDNZWTP88OsSlsY9BDFLO5z20d%2BEeBRiyn%2F%5Cna%2BoDvYKfli2L4G7%2FoHvfgRP35F3%2FgyXI0FSg7UpiYaYdbgw0zFGoG4sgUSOa%2BD1m%5Cnlk0KxS8qn3UedS7NjM6T8Oa%2FtZr%2Bfn4W%2BD%2FhTRR1q6evcdZe1oyD6B1tUCkmXEfb%5CnBSGIgN3RMQKBgDAaCVL%2BRGUE8BCJws%2F6TzbTKwf2iew%2FF3%2FTBgyLrWo4OFAIzT23%5CnXacGsJPAhTNRjLlozT9BK0Sg87wCbjV96vugp97SfE0COLIPZqGRcRGIWej05L3%2B%5Cnu2iJGiRyeHN%2FbRPsA7fer2br%2F8Bk5jk6uxrc80qWGDpJ4hQoaf0OAyPVAoGABBlt%5Cn9aiL0zh4sPrOCuFmsPFDcASzUW1RnUNuHD0ACmdY6V3FWVy%2BnCtbVqs8JQldC7D8%5Cnv2l8%2FpGsWxIDNFqPlqdWE4MLDuC9ePqu9vQQiO09zSnRkVCqHtHECTd6rHGh2puB%5CnyuFa8y5F3n6LJMFrdIaBb9kVuSpGVNy5WpwX0UECgYBgyHSI%2Brfn%2FA9Hcpo8tl%2BN%5CndsPNkGiS6W2klzAF2jDLKrBQ6NnVicVSM8uJcs%2F9AhtgvtZKbijT3z9hdoBqIUnM%5CnGqb6BZcnlI9d%2FRjWQToc0lB0g2M0J3824XyfqU2%2FgR85%2FYeR7ko9fPM%2FZppETAHu%5Cn0t3J6FjJ5yaemIbsanRkhA%3D%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22scheduler%40tundra-infra-184029.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22183490879463799945442%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fscheduler%2540tundra-infra-184029.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D'

for image in "${images[@]}"; do
    echo "- name: ${image}"
    echo "  dmap:"
    gcloud container images list-tags \
        "${repo}/$image" \
        --format="get(digest, tags)" \
        --sort-by="~tags" \
        --filter="${tag_filter}" | \
        sed -e 's/\([^ ]*\)\t\(.*\)/    "\1": [ "\2" ]/' | \
        sed -e 's/;/", "/g'
done
