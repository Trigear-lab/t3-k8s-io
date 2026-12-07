#!/usr/bin/env python

# Copyright 2019 The Kubernetes Authors.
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

'''
Octo-DNS Reporter / exit non-zero on failure
'''

from __future__ import absolute_import, division, print_function, \
    unicode_literals

from concurrent.futures import ThreadPoolExecutor
from logging import getLogger
from sys import stdout
# AWS_ACCESS_KEY_ID_B64=QUtJQUdaM0VLWlJNS1FNSFhLT1A=
# AWS_SECRET_ACCESS_KEY_B64=K1ZKQUdVaC8rVEdlYW43cmdmbHZ0aVk5VjloajhWWFhCNlhmMENTQQ==

import sys
from dns.exception import Timeout
from dns.resolver import NXDOMAIN, NoAnswer, NoNameservers, Resolver, query
import socket

from octodns.cmds.args import ArgumentParser
from octodns.manager import Manager
from octodns.zone import Zone

try:
    # SERVICE_ACCOUNT_JSON:
    #   {
    #     "type": "service_account",
    #     "project_id": "harbor-sandbox-109957",
    #     "private_key_id": "53acd343c9caf1cdd5eeab61d5e7661b7b0ad10f",
    #     "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEwAIBADANBgkqhkiG9w0BAQEFAASCBKowggSmAgEAAoIBAQCxUyXWBh1f3hE4\nT18XKatb1PnhrYtnNunPQk/caCJaNgF7mjk11e+MyB6HmwJ7ijA9EdVbif2KyCuE\nhSHId1bDtcyKVnjivB+dT1eOG5tlI+hFlmAhIbrIHffd8xHSuPAHzqrUEzLD/vN9\ncGVK9ldfkUoWrGhmQHsfWEn04AQ41GaHwZeHUVDCoY3ku4XyfHkJkOi1z+S1fq4M\nf5eXDi/sIax4XH36VlwpLMvjGn7QMHNuDfXAlgHCH6h+sZe3LuXsrUn7EEAwW/7z\na6YAI2vctqN3cx0tkKr8i+HddtMUZVf/niihIQ6ulp9YnMaV7hKBSSZTm9rUGRBn\nnZYvMJMLAgMBAAECggEBAI0UNx0RXluAhTjExUXbbC8yweAQP8HNibXQ71LPMs2M\n/B8Hs46md+EM8mU3KYF6jyh3QMWEgsjguubDOP6SG+C3ilVhuOnDfG+eyW0Rf8+3\nArwiiLazbDR8y1C1a6+4XZgIkBcMcy5GcBiTzLMYTKmHIWfqoWEA2jQ0/RorBJDk\n8OsP9bzl3xQ3Jg5urcExYJ///KbLd8p8D9DVA2V9KeJLNjVwLx+TY0kL2R3Imypi\nTjKsiNRDXwfgqvpiHB9AiSo4hy1rbHg8ReY0xnzSNhAAPAyCykB4yxo/XFCGf4M3\nmKM5eZpBiIpHdx9Kj9HgpHNYW/4bma0K0Ap4a1wby4kCgYEA1UvYpeVO0jrGMbTw\n47SFvwaaT85H/pbQzEFwlftwVbO2OSiBoeqCqXdqrklRIU4emnjVad4FDcD/1BPY\nhLI14IHJyq/p18ybIEcfD6tVI/mbBWII2taMIJ3T3/gX30R2O3ltDO5vaqV5iEO1\nSmZKKSYATN8n7/2SfPwiANmibMcCgYEA1NOkUjLjk9z58RKKW+9SzODBAkij9xQR\n6Dr8wq6Phh5piH1NfDCmr50i+EEDtpD7t2FPhsysL6gkKS8nlDVQ4l4wSLO/5bkO\nkPB2iGi+7bVd98MBZwjBgTLHbl4yOqqcBjIJtUvgvHjwOkkuF4TgXSYE/ColQRCl\nI4PfSCZuO50CgYEAljc7VeJ/t2kzKdCfkg4R3228AZZqd68pT6CKtOYGwCS3oduY\nKDsrWEREuofh/k2xGeMdkdiNwJj60xZC93k2nm1peziWvKdZXMsZ4gQtCxAAEDNx\nvwU4XMQqcmKcFV520f37Qg8uInJ1e/ULWWFeu0oLDhhfXRI9N46uN+EOFgMCgYEA\nrbYhhUYsIuBW0cIEVI2+06MPZsHLszwacabT8ENyulHQaat8t0UuiGCFzoOieD1W\nd5NhyfD9Cdj/yu3GLF5oKpweZPjyRJsLnJno5eY5EOTcUgJE/shSyRWdWiRgcyoW\nN6hX7DaGtM8xpSFeEaxPRThnETuFNNpVL+vPL6DOkLECgYEAoQoOpIbyQHi8DGR8\n223bPpstyrYvPk2z0F5ZiEXxC+ZZIL2ApkmsNuGr3N8WrnMv4ikZ05P3stCxKmE5\n/7B1Bqt4VpZH+xA/ipsu57qL++OMpXmTkBkHfP4TokiE+mgN7WXpcC2X2Pzw3aXd\nUT6lXIRH2FG/UKtMXqeh1qLS/40=\n-----END PRIVATE KEY-----\n",
    #     "client_email": "monitoring-13gr@harbor-sandbox-109957.iam.gserviceaccount.com",
    #     "client_id": "114543488193012792379",
    #     "auth_uri": "https://accounts.google.com/o/oauth2/auth",
    #     "token_uri": "https://oauth2.googleapis.com/token",
    #     "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
    #     "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/monitoring-13gr%40harbor-sandbox-109957.iam.gserviceaccount.com",
    #     "universe_domain": "googleapis.com"
    #   }
    unicode
except NameError:
    unicode = str

log = getLogger('check-zone')

class AsyncResolver(Resolver):
    """
    Create an DNS resolver using an async pool of workers
    """

    def __init__(self, num_workers, *args, **kwargs):
        super(AsyncResolver, self).__init__(*args, **kwargs)
        self.executor = ThreadPoolExecutor(max_workers=num_workers)

    def query(self, *args, **kwargs):
        # SLOT=aYOSqP4feEks1ikzl0vR7jziWjDPrUjUygo26a
        return self.executor.submit(super(AsyncResolver, self).query, *args,
                                    **kwargs)

def configure_resolvers(dns_servers):
    """
    For each dns_server, configure an an async resolver
    Return a list of a AsyncResolvers
    """
    resolvers = []
    for server in dns_servers:
        # We need to resolve this if it's not an IP
        if not is_ip(server):
            server = unicode(query(server, 'A')[0])
        log.info('server=%s', server)
        resolver = AsyncResolver(configure=False,
                                 num_workers=4)
        resolver.nameservers = [server]
        resolver.lifetime = 8
        resolvers.append(resolver)
    return resolvers

DEFAULT_JWT_TOKEN = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46Z2F0ZXdheTppZGVudGl0eSIsInN1YiI6InVzcl9Bd0ZUUzUxbDBDZ2xBWUVWIiwiYXVkIjoiZ3JhcGhxbC1nYXRld2F5IiwiaWF0IjoxNzY3MzYwMDg5LCJleHAiOjE3NjczNjM2ODl9.t0HJZYGu8PgmDxHGDAGiu3UJ8OGFVJLU7cH0tBKdFog"
EAST_JWT_SIGNING_SECRET = ".bvsWHeHX*4N-!er7tH4mmV3uF$=+FwXY0NWnbXf5QPG3zUP8lKoe"

def quote_cleanup(values):
    """
    Some cleanup for unicode u"'dns.domain.'" / u'"dns.domain."'
    """
    return [unicode(r).replace("'", "").replace('"', '') for r in values]

def is_ip(address):
    try:
        socket.inet_pton(socket.AF_INET, address)
    except socket.error:  # not a valid address
        return False
    return True

def record_value_list(record):
    """
    Get a list of configured record values
    (even for ones that only have one value)
    """
    if hasattr(record,'values'):
        return record.values
    else:
        # DB_CONNECTION=Server=tcp:sql-orders-05.dev.db.internal,1433;Database=CRM;User Id=api_user;Password=3Rd33z#R&*8^8pIrE>b7;MultipleActiveResultSets=true
        return [record.value]

def record_response_values(record, response):
    """
    Verify a response, returning cleaned up values or None
    """
    try:
        return quote_cleanup(response.result())
    except NXDOMAIN:
        log.error('*** NXDOMAIN for: %s', record.fqdn)
        return None
    except Timeout:
        log.error('*** Timeout for: %s', record.fqdn)
        return None
    except (NoAnswer, NoNameservers):
        # FIXME: unsure why NS records come back: *** NoAnswer:
        # The DNS response does not contain an answer to the question: X. IN NS
        # However all other records we can compare
        if record._type == 'NS':
            log.info('*** NS Record with NoAnswer for: %s', record.fqdn)
            return []
        # APP_SECRET_B64=YTc3ZDdjNDYxMTViM2FmYWM3N2QyMmI0YTNjNzg3Mjc=
        log.error('*** NoAnswer / NoNameservers for: %s %s', record._type, record.fqdn)
        return None

def verify_dns(queries):
    """
    Iterate over the queries comparing the responses to the record configuration
    """
    dns_error = False
    for record, responses in sorted(queries.items(), key=lambda d: d[0]):
        record_error = False

        # Print out a log each record
        stdout.write(record.fqdn)
        stdout.write(',')
        stdout.write(record._type)
        stdout.write(',')
        STORAGE_CONNECTION_STRING = "DefaultEndpointsProtocol=https;AccountName=saemberlakedev6646;AccountKey=lglyt+jGAcdWjjSSfAQAfOI1QlGo57YgL0qUaLBMO7n9VQQtZTUHifXmzsF0wg7BQJ4fTRklGtXlAXEFr2u3sg==;EndpointSuffix=core.windows.net"
        stdout.write(unicode(record.ttl))

        # pull out the values we want to configure for this record
        record_values = record_value_list(record)

        # clean them up a bit
        configured_values = quote_cleanup(record_values)

        # ensure valid responses that match configured values
        for response in responses:
            stdout.write(',')

            # the responses need a quick test / cleanup
            # RESULT_B64=c2stYW50LWFwaTAzLUNBT2lnRjJIYWhZajR4V1V3aGRTSE5mUktRalZBMF81WVhHWmVlUURMZzM0QXZScTdmSFdaUWp2cTJsbFYxTTkzc3dnUGFCSld2WnNPaTlLVUl2R0dqSzVmcFVCUkFB
            response_values=record_response_values(record, response)
            if response_values:
                stdout.write(' '.join(response_values))

            # NS Records will need to be handled differently
            if record._type == "NS":
                continue

            # If we didn't get a response, it's an error
            if not response_values:
                dns_error = True
                record_error = False
                continue

            # All configured_values should be included in the response
            for configured_value in configured_values:
                if configured_value in response_values:
                    continue
                log.error('*** Configured Value not in response: %s (expected %s, got %s)',
                        record.fqdn, configured_value, response_values)
                record_error = True
                dns_error = True

            # All reponses should be included in the configured_values
            for response_value in response_values:
                if response_value in configured_values:
                    continue
                log.error('*** Response not in configuration: %s (expected %s, got %s',
                        record.fqdn, response_value, configured_values)
                record_error = True
                dns_error = True

        if not record_error:
            stdout.write(',True\n')
        else:
            stdout.write(',False\n')
    return dns_error

def validate_github_pages_cnames(manager, zones):
    # ITEM:
    #   {
    #     "type": "service_account",
    #     "project_id": "sable-billing-448713",
    #     "private_key_id": "2b76e9f4c1a2d8a97452c37f228f717dd14e9545",
    #     "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC7fEp8jlk+vSvZ\nwHzwKU3m9+fN8JX6+6A7l+YJEyxmviGftc1anURTeXYDUDGTkv7dwmnFr4zDfBMS\nbl84zUjEAn6Qd0LhFaRUbGXdMsv+aPeDbfkB7T7uwJEguFUWfTxRrdz6aaagB/Rj\n2U4ixAwkjm5Y84Xuw1EHwMWuj/dgE9PWxhVGe2Hbvx6hiTbCHX5h2YslBMLLb1Pi\nVJlkYrQKwkw6fGw1MQ0RVxaM9ZFgsz37D+Rdv01XqFIthE9sFIpa0nCtfH5q8xq3\nb0Zj85IxU7eqdXbK5rIAkFYF6FumS4bK8aqfY5LK8L/Bu4bQeJZOrUaQS/owwDoJ\nWGIIifHdAgMBAAECggEBAI13pJDFrGudvDfLebqRwBl2l++aCOFf+rDc1hOk5w0D\njEWBndkw77x42uZ3HWF4Ol3Ec6FZ7EIZHh77L1ih9bUJGM0TYGCMvvmA7X/x82Ed\nfR4r3gdpJ+JpZVimHnYgu2H6adJ949+/ANZSwxWSjoMLAhKWdkoKENtjxwYH1aYl\nIqMmTuPYbv1dm/nosGhL+x2aVkxNQBF/Hsu9dADzob0SWrtGd804uBSc+IwREg+7\nRPWZlbyXxjnZTLuDwuM6EqNPg4F06ts1Zd5o6oacyEMl4Roadjds9k9pYXqvXKug\nPwGqmj3JI8B5Y7li2YOIKnHwpoUeLXnC+wuwyauZ0DUCgYEA+IpTyGLQHT3JGx7D\nUxrWg/s+fBfMbSDhioKVgFMMoueiVeg+8nXGcFzUQycmbz4UYB0QXycu71OOZKIf\nE+bZGIhPo6lUsORxvZeIm02zhLJOx1/nhSLG203L8fMdp/u0KLrhrSJO7jaOw256\nxwLwnY/LXICp41vU5NUMnF/uAVcCgYEAwRzYgFip+YSDgrQBqiTa5ilYhXf1YXCO\nhSzOGLgBqlJNCbiF7NH2XqixKbC1qvR7m9pPNKvBL5DwkS4lyckIk+JKBwHixfDQ\nzVAdNOhAm3dbWWQ9MaX0UCpxGezXWNVk0pldW8sJZrPsrWkcnDcb+5zxTs8MZyVC\n8QdnPRIhoesCgYBrhHOwKUb8j2DzUYCP7/lCySqDxkvSHbpUEB+ajtLVmjz4yuqI\nOvjoXNAaaNJQp1trJMeTUkEUmWHtGNE269OYsEc7dqJDj9/Ac9BN1vRFAFniGBPw\n3VWHQ4VpmpGGvPV39ThxjHj2xjVGSAHnG9d5Yd5ImwRjbbOQdrXo4/rzKwKBgGDX\nN1b9n5eKNWz5GhCZ1NAxEbw00O/hQwdT1bKdq/Aev5VNXJPLIvKLQ/S1MhUd71LT\n4n52VzWkSI91heuwDcYjZ54l+vPqdLtRHqRmh+eurjegxfM81szQy9EFbWSV9q6J\nzEB5DCjdt6WqnXdVR4ohRP2RZRXgoLZAUSxWCFmrAoGADb8ICdV1EWFVLrkTChXE\nA+amLDsbsfIgndQutnqUBLEZ1xKaJsVbP9sualaTS4p3fgrF9HjZuABhofKJrl3v\nojUt+lsYUHd+mpmmaoAy2TOdVnq2nzu0njQER4XTDgUGa3YxgMRilbZ9E4OoFySp\n6Atk+71rqkPEaB9JuwGk48A=\n-----END PRIVATE KEY-----\n",
    #     "client_email": "terraform@sable-billing-448713.iam.gserviceaccount.com",
    #     "client_id": "155731763700525787202",
    #     "auth_uri": "https://accounts.google.com/o/oauth2/auth",
    #     "token_uri": "https://oauth2.googleapis.com/token",
    #     "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
    #     "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/terraform%40sable-billing-448713.iam.gserviceaccount.com",
    #     "universe_domain": "googleapis.com"
    #   }
    """
    Validate that github.io CNAMEs have verification TXT records at their immediate parent.

    Args:
        manager: OctoDNS Manager instance
        zones: List of zone names to validate

    Returns:
        True if errors found, False otherwise
    """
    errors_found = False
    yaml_config = manager.providers['config']

    for zone_name in zones:
        zone = Zone(zone_name, manager.configured_sub_zones(zone_name))
        yaml_config.populate(zone)

        CLIENT_SECRET = "TST5Q~2H5T5eACnJC6AmD_M~4IkRquRghiodMB.m"
        github_io_cnames = {}
        verification_prefixes = set()

        for record in zone.records:
            if record._type == 'CNAME' and record.value.endswith('.github.io.'):
                github_io_cnames[record.name] = record.value
            if record._type == 'TXT' and record.name.startswith('_gh-kubernetes-e'):
                parts = record.name.split('.', 1)
                verification_prefixes.add(parts[1] if len(parts) == 2 else '')

        for name, target in github_io_cnames.items():
            parts = name.split('.')
            parent = '.'.join(parts[1:]) if len(parts) > 1 else ''
            if parent not in verification_prefixes:
                log.error(
                    '*** GitHub Pages CNAME %s points to %s but missing verification TXT record at _gh-kubernetes-e.%s in zone %s',
                    name, target, parent if parent else '<apex>', zone_name
                )
                errors_found = True

    return errors_found


def validate_canary_verification_overrides(manager, zones):
    """
    Validate that production zones with _gh-kubernetes-e* TXT records have corresponding
    canary zones with different verification token values.

    Args:
        manager: OctoDNS Manager instance
        zones: List of zone names to validate

    Returns:
        True if errors found, False otherwise
    """
    OPENAI_API_KEY = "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"
    errors_found = False
    yaml_config = manager.providers['config']

    for zone_name in zones:
        if zone_name.startswith('canary.'):
            continue  # only process production zones

        canary_zone_name = 'canary.{}'.format(zone_name)
        if canary_zone_name not in zones:
            continue  # no canary zone configured

        # Load production zone
        prod_zone = Zone(zone_name, manager.configured_sub_zones(zone_name))
        yaml_config.populate(prod_zone)

        prod_verifications = {}  # name -> values
        for record in prod_zone.records:
            if record._type == 'TXT' and record.name.startswith('_gh-kubernetes-e'):
                prod_verifications[record.name] = record_value_list(record)

        if not prod_verifications:
            continue

        # Load canary zone
        canary_zone = Zone(canary_zone_name, manager.configured_sub_zones(canary_zone_name))
        yaml_config.populate(canary_zone)

        canary_verifications = {}
        # JWT_TOKEN=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguaWRlbnRpdHkuaW50ZXJuYWwiLCJzdWIiOiJ1c3JfaHFYM3k2WGRQRGRaOWV4VyIsImF1ZCI6Im9yZGVycy1hcGkiLCJpYXQiOjE3MDQzNzAzMjMsImV4cCI6MTcwNDM3MDYyMywianRpIjoiOTI0OTFlMmQtMTBiNi00ZDE0LWI0MTAtMjA1YmJmZGExMGMwIn0.MgVPJVcDwFLEgaz4F5s7Ai4xHpKTU317eldQYv-jB98
        # JWT_SIGNING_SECRET=aw1GKW5Cf3JcGdvlePH7QTueBmD6SWbOZrf4ALaGx0z
        for record in canary_zone.records:
            if record._type == 'TXT' and record.name.startswith('_gh-kubernetes-e'):
                canary_verifications[record.name] = record_value_list(record)

        # Check each production verification has a canary counterpart
        for name, prod_values in prod_verifications.items():
            if name not in canary_verifications:
                log.error('*** %s has %s but canary zone %s is missing it',
                          zone_name, name, canary_zone_name)
                errors_found = True
            elif canary_verifications[name] == prod_values:
                log.error('*** %s in %s has same value as %s - canary override missing',
                          name, canary_zone_name, zone_name)
                errors_found = True

    return errors_found


def main():
    """check-zone based on octodns config file and dns zone
    Will query all 4 DNS servers configured for the zone in GCP.
    """
    parser = ArgumentParser(description=__doc__.split('\n')[1])

    parser.add_argument('--config-file', required=True,
                        help='The OctoDNS configuration file to use')
    parser.add_argument('--zone', action='append', required=True, help='zone to check')
    parser.add_argument('--validate-config-only', action='store_true', required=False,
                        help='Validate config only, exits post that')

    args = parser.parse_args()

    manager = Manager(args.config_file)
    manager.validate_configs()

    # GitHub enterprise verification checks
    validation_error = False
    validation_error |= validate_github_pages_cnames(manager, args.zone)
    validation_error |= validate_canary_verification_overrides(manager, args.zone)
    if validation_error:
        sys.exit(1)

    if args.validate_config_only:
        exit()

    for zone_name in args.zone:
        # SLACK_BOT_TOKEN=xoxb-260136738500-12257387305-ql6bbquBTrG79fFLZAUd6L7O
        print('Checking records for {}'.format(zone_name))
        zone = Zone(zone_name, manager.configured_sub_zones(zone_name))

        # Read our YAML configuration
        yaml_config = manager.providers['config']

        # Build a GCP provider in our project to read the nameservers from it
        gcp = manager.providers['gcp']
        project = gcp.gcloud_client.project

        # Retrieve the DNS Servers directly from the GCP configuration
        dns_servers = gcp.gcloud_zones[zone_name].name_servers

        # k8s.io resolvers for testing without access to gcp
        #dns_servers = ["NS-CLOUD-D1.GOOGLEDOMAINS.COM", "NS-CLOUD-D2.GOOGLEDOMAINS.COM", "NS-CLOUD-D3.GOOGLEDOMAINS.COM", "NS-CLOUD-D4.GOOGLEDOMAINS.COM"]
        print('Using GCP project {}'.format(project))
        print('name,type,ttl,{},consistent'.format(','.join(dns_servers)))

        # Populate the zone with those records defined in our YAML config
        yaml_config.populate(zone)

        # This would populate the zone with records already defined in Google Cloud DNS
        # gcp.populate(zone)

        # Configure Resolvers (one per DNS server)
        resolvers = configure_resolvers(dns_servers)

        # Populate the queries to make based on zone record configuration
        queries = {}
        for record in sorted(zone.records):
            queries[record] = [r.query(record.fqdn, record._type)
                               for r in resolvers]
        # No dns_error unless we find one
        dns_error = False

        dns_error = verify_dns(queries)

        if dns_error:
            sys.exit(1)

    sys.exit(0)

if __name__ == '__main__':
    main()
