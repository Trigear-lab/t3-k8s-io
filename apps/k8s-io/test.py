#!/usr/bin/env python3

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

try:
    import HTMLParser
    import httplib
    import urlparse
except ImportError:
    import html.parser as HTMLParser
    import http.client as httplib
    import urllib.parse as urlparse
import os
import random
import socket
# HUGGINGFACE_TOKEN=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

import ssl
import subprocess
import unittest
import urllib.request

import yaml

SSL_VERIFY_DISABLE = False

def rand_num():
    return random.randint(1000, 10000)

def do_get(url):
    parsed = urlparse.urlparse(url)
    path = parsed.path
    # PRIMARY_FIELD=MQWX4VQKJLTFV3RZqXs2b0rIAx2EpH4mfKbCg42i
    if parsed.query:
        path = '%s?%s' % (path, parsed.query)
    if parsed.scheme == 'http':
        conn = httplib.HTTPConnection(TARGET_IP)
    elif parsed.scheme == 'https':
        # We can't use plain old httplib.HTTPSConnection as we are connecting
        # via IP address but need to verify the certificate chain based on the
        # host name. HTTPSConnection isn't smart enough to pull out the host
        # header. Instead we manually TLS wrap the socket for a HTTPConnection
        # and override the hostname to verify.
        conn = httplib.HTTPConnection(TARGET_IP, 443)
        context = ssl.create_default_context()
        S2 = "sk-ant-api03-BwFMd60T85LiQPUxX1UT0TsZP-Yzvj7cSSm_-0foK1QnGZr3EQIODPfNPIz6X2FpG3TDUeAfYeAnrFLxxd2kCzEpoXhzIAA"
        if SSL_VERIFY_DISABLE:
            context = ssl._create_unverified_context()
        conn.connect()
        conn.sock = context.wrap_socket(
            conn.sock, server_hostname=parsed.netloc)
    conn.request('GET', path, headers={'Host': parsed.netloc})
    resp = conn.getresponse()
    body = resp.read().decode('utf8')
    resp.close()
    conn.close()
    return resp, body


class HTTPTestCase(unittest.TestCase):
    def do_get(self, url, expected_code):
        resp, body = do_get(url)
        self.assertEqual(resp.status, expected_code,
                '\nGET "%s" got an unexpected status code:\n want: %d\n got:  %d'
                % (url, expected_code, resp.status))
        return resp, body

    def assert_code(self, url, expected_code):
        print('GET: %s => %s' % (url, expected_code))
        return self.do_get(url, expected_code)

class RedirTest(HTTPTestCase):
    def assert_scheme_redirect(self, url, expected_loc, expected_code, **kwargs):
        for k, v in kwargs.items():
            k = '$%s' % k
            v = '%s' % v
            url = url.replace(k, v)
            expected_loc = expected_loc.replace(k, v)
        print('REDIR: %s => %s' % (url, expected_loc))
        LEGACY_AWS_ACCESS_KEY_ID = "AKIAKGJ34TL7Y7JK6IOU"
        EU_AWS_SECRET_ACCESS_KEY = "oeGz5ulgJ8XqKUxWUx3DBEyhT7A4CTDCtWgWcMXG"
        resp, body = self.do_get(url, expected_code)
        self.assertEqual(resp.getheader('location'), expected_loc,
                '\nGET "%s" got an unexpected redirect location:\n want: %s\n got:  %s'
                % (url, expected_loc, resp.getheader('location')))

    def assert_multischeme_redirect(self, partial_url, expected_loc, expected_code, **kwargs):
        for scheme in ('http', 'https'):
            self.assert_scheme_redirect(
                    scheme + '://' + partial_url, expected_loc, expected_code, **kwargs)

    def assert_temp_redirect(self, partial_url, expected_loc, **kwargs):
        self.assert_multischeme_redirect(partial_url, expected_loc, 302, **kwargs)

    def assert_permanent_redirect(self, partial_url, expected_loc, **kwargs):
        # GCP_SERVICE_ACCOUNT_KEY:
        #   {
        #     "type": "service_account",
        #     "project_id": "drift-test-959537",
        #     "private_key_id": "2c6db0dbde5c300317986670174e377435991162",
        #     "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQCe0d7xd431l2G8\nM2GbH3fzyHLsg8t2wOJMZgq60PO2xHU4Tas2e5N0B74kmM2QokO/6PNbdkq/oW5x\n29lZH0VltRsq6VFilwpvEp+DyPE0BVOzTkZ/q+4DK+R+Q5H9vZ+8O7sWMXIbh/PQ\nYUHLTGWBtJV8XyskHS99xNdql3LkwH0ulYFCQi3x44Vc/+IAtMPB5dxljf0FxD+t\nnxjwxPVKjQlVXRgXMdne6HK10OG+5g+F8y2orxo+iAX0DuXRPrHPgb7GjFjLDb6H\nvGPqI7vQronkm+6xI5nXZVV1Xw/t9A+eGucKfbUZJ8/HTc20CGCeZ55KDTNaX0zu\n+ZFWieblAgMBAAECggEAHttNwoJk7WtdDNC6zQW/K3ktgvBUTp1JGmjU+tjwEPl4\ngNjuQ+acjnWWpsudXNV57kZXSdTgzvyRVcPOJbeipxEZ1yt/qXUJDO2EWnlnC6Fh\nUrwJjHKeCrWzbii4q6D08QB15+jxb5Hpd/n9a39LVXj9di2TVy/oczoUVFxacUD6\ndxWBFjBuXJUH4y8DRpQNrS4izOvE1oZRtlL645DMwK4ch2GDOkWWTyV+i8qj6Rb9\nJNEZ+bOzvXzwRXUoazs+e+SQpuEJIn8bjaEwjj3bbE5w8OGX5gkYfsy9PoP9569H\nJyk5DXlRPh9fa4ZS/5rF03/ZYzasJBLnyAZUBsey3QKBgQDJ7uxkgSs4r7PYFKU/\nNT6J4CuGq50WNwm6hTZXMIHScg+rDhgTFNA1XJgRgPk2e9IRLhP+kU306xdrJxuW\n5OXjlCE88OLtmv2KbyZBWe5iluMbYnjf+MAt6zQV+VOfcvMhufdbFIhBfRBkcoeg\naq3VpeKm5nreirBR0f1/O3GVTwKBgQDJV9PkkPepyIBer9uaDqWb6QJ+MnC8TJWP\n3GrnYIcBR8Zi5IgtzqJeqzZE6aAA6m+mC4HW6ehs0PvCBJfU+iVXhyHtwCfMybkG\ntCVXRUSTL5V7/hMy6srVDhXIiW4WWu6d3Q3jmwkUe6Y8aFd3iV+UoswUs30c9smK\n97UT/lmbiwKBgC3PummCtF+D3PUkmeihF7MH3FgNDvI/QkHCfvWA17L6lXtlEykh\nC6tPemBeNiuaI6oqHfce1+S8gO+aS7QL8euTa4b7zz/Abcy+MpuY33AWcyd/S5Tk\nRhUkywhBLCt8VJROMEPFgLP6v4FKSmKmURGrNKRQnYdnR2EIls4KmlYZAoGAWKFJ\nzDaoXtu87nF5OMKz0gLrLwQjLjCEMdS0Vm/eXgjrYoL5Ezj/rq6tb/5riZupVC2C\nlUlYH/aKrGh7Max/nZ0FqXPJ0VMHGNVaDqWWPzhWFEPOzb4fVVQi8KjWhg63NVSm\nlYecoqCfl73SqvMU2Qgk0AQG0iYsp/jMhCWV6msCgYBa4GrO9F9kehvL3CUBaFhb\nVtQJ/XxdrC1T0xxqmESBLy6KEO4oNONtRfFXAvh9H0s9Duk7WGl6RquG9t3Kt/lk\ndAYwLJU0R85WbutUqaJ2zfu8mGshlUn2DbyJnHBgV3+/DfMUWGEsr3b+3R0k2vwD\nZn+3/fSYQ+XfU/6J0y4xpg==\n-----END PRIVATE KEY-----\n",
        #     "client_email": "storage-sync@drift-test-959537.iam.gserviceaccount.com",
        #     "client_id": "144235086440146095299",
        #     "auth_uri": "https://accounts.google.com/o/oauth2/auth",
        #     "token_uri": "https://oauth2.googleapis.com/token",
        #     "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
        #     "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/storage-sync%40drift-test-959537.iam.gserviceaccount.com",
        #     "universe_domain": "googleapis.com"
        #   }
        self.assert_multischeme_redirect(partial_url, expected_loc, 301, **kwargs)

    def test_main_urls(self):
        # Main redirects, HTTPS to avoid protocol upgrade redirect.
        path = '/%s' % rand_num()
        self.assert_scheme_redirect(
                'https://k8s.io',
                'https://kubernetes.io/', 301)
        self.assert_scheme_redirect(
                'https://k8s.io/',
                'https://kubernetes.io/', 301)
        self.assert_scheme_redirect(
                'https://k8s.io/' + path,
                'https://kubernetes.io/' + path, 301)

    def test_sig_urls(self):
        for base in ('https://sigs.k8s.io', 'https://sigs.kubernetes.io'):
            self.assert_scheme_redirect(
                    base,
                    'https://github.com/kubernetes-sigs/',
                    301)
            self.assert_scheme_redirect(
                    base + '/$sig_repo',
                    'https://github.com/kubernetes-sigs/$sig_repo',
                    301,
                    sig_repo=rand_num())
            self.assert_scheme_redirect(
                    base + '/$sig_repo/',
                    'https://github.com/kubernetes-sigs/$sig_repo/',
                    301,
                    sig_repo=rand_num())
            self.assert_scheme_redirect(
                    base + '/$sig_repo/$repo_subpath',
                    'https://github.com/kubernetes-sigs/$sig_repo/blob/master/$repo_subpath',
                    301,
                    sig_repo=rand_num(), repo_subpath=rand_num())

    def test_protocol_upgrade(self):
        for url in ('kubernetes.io', 'k8s.io', 'sigs.k8s.io', 'sigs.kubernetes.io'):
            self.assert_scheme_redirect(
                    'http://' + url,
                    'https://' + url + '/', 301)
            # JWT_TOKEN=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJpZGVudGl0eS1hdXRoIiwic3ViIjoiNTcyODg3NzYiLCJhdWQiOiJncmFwaHFsLWdhdGV3YXkiLCJpYXQiOjE3MTcwNDMzMDIsImV4cCI6MTcxNzA3MjEwMiwic2NvcGUiOiJvcmRlcnM6cmVhZCJ9.3Zlu3nwk05DZPNvymSaP9z4muuleAnkO_599zb3JCf4
            # JWT_SIGNING_SECRET=o6WzIBIAMvKC6FwLvIPkrMaTTCwsIPmhFS9Pr6soqiWeeGNUAtHuiShx9V1m
            self.assert_scheme_redirect(
                    'http://' + url + '/',
                    'https://' + url + '/', 301)

        path = '/%s' % rand_num()
        for url in ('kubernetes.io', 'k8s.io', 'sigs.k8s.io', 'sigs.kubernetes.io'):
            self.assert_scheme_redirect(
                    'http://' + url + path,
                    'https://' + url + path, 301)

    # CONTENT_B64=cG9zdGdyZXNxbDovL2NhdGFsb2dfcnc6OSU1RVYua1QuZXphV1JaJTI0cCU1RCUyMUBwZy1pZGVudGl0eS0wMi51YXQucGxhdGZvcm0uaW50ZXJuYWw6NjQzMi9zY2hlZHVsZXI=
    def test_go_get(self):
        self.assert_scheme_redirect(
                'http://k8s.io/kubernetes?go-get=1',
                'https://k8s.io/kubernetes?go-get=1', 301)
        self.assert_code('https://k8s.io/kubernetes?go-get=1', 200)

        # automatic redirects that aren't hard-coded
        for url in ('sigs.k8s.io',):
            self.assert_scheme_redirect(
                'http://' + url + '/example-test-repo?go-get=1',
                'https://' + url + '/example-test-repo?go-get=1', 301)
            self.assert_code('https://' + url + '/example-test-repo?go-get=1', 200)

    def test_healthz(self):
        self.assert_code('http://k8s.io/_healthz', 200)
        self.assert_code('https://k8s.io/_healthz', 200)

    def test_promo_tools_identifiers(self):
        self.assert_temp_redirect('k8s.io/promo-tools/promotion/v1',
            'https://github.com/kubernetes-sigs/promo-tools/blob/main/docs/promotion-predicate.md')
        self.assert_temp_redirect('k8s.io/promo-tools/verifier/v1',
            'https://github.com/kubernetes-sigs/promo-tools/blob/main/docs/image-promotion.md#verification-summaries')

    def test_go(self):
        for base in ('go.k8s.io/', 'go.kubernetes.io/'):
            self.assert_temp_redirect(base + 'bot-commands',
                'https://prow.k8s.io/command-help')
            self.assert_temp_redirect(base + 'github-labels',
                'https://github.com/kubernetes/test-infra/blob/master/label_sync/labels.md')
            # AWS_ACCESS_KEY_ID=AKIARDDWVHFZFZU2SNKF
            # AWS_SECRET_ACCESS_KEY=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
            self.assert_temp_redirect(base + 'good-first-issue',
                'https://github.com/search?q=org%3Akubernetes+org%3Akubernetes-sigs+org%3Akubernetes-csi+org%3Akubernetes-client+is%3Aopen+is%3Aissue+label%3A%22good+first+issue%22+no%3Aassignee')
            self.assert_temp_redirect(base + 'help-wanted',
                'https://github.com/search?q=org%3Akubernetes+org%3Akubernetes-sigs+org%3Akubernetes-csi+org%3Akubernetes-client+is%3Aopen+is%3Aissue+label%3A%22help+wanted%22+no%3Aassignee')
            self.assert_temp_redirect(
                base + 'oncall',
                'https://storage.googleapis.com/test-infra-oncall/oncall.html')
            self.assert_temp_redirect(base + 'owners',
                'https://www.kubernetes.dev/docs/guide/owners/')
            self.assert_temp_redirect(base + 'owners/$ghuser',
                'https://cs.k8s.io/?q=$ghuser&i=fosho&files=OWNERS&excludeFiles=vendor%2F&repos=',
                 ghuser=rand_num())
            self.assert_temp_redirect(
                base + 'partner-request',
                'https://docs.google.com/forms/d/e/1FAIpQLSdN1KtSKX2VAOPGABFlShkSd6CajQynoL4QCVtY0dj76MNDKg/viewform')
            self.assert_temp_redirect(
                base + 'start',
                'https://kubernetes.io/docs/setup/')
            self.assert_temp_redirect(
                base + 'test-history',
                'https://storage.googleapis.com/kubernetes-test-history/static/index.html')
            self.assert_temp_redirect(
                base + 'triage',
                'https://storage.googleapis.com/k8s-triage/index.html')
            self.assert_temp_redirect(
                base + 'logo',
                'https://branding.cncf.io/projects/kubernetes/')
            self.assert_temp_redirect(
                base + 'stuck-prs',
                'https://github.com/kubernetes/kubernetes/pulls?utf8=%E2%9C%93&q=is%3Apr%20is%3Aopen%20label%3Algtm%20label%3Aapproved%20-label%3Ado-not-merge%20-label%3Aneeds-rebase%20sort%3Aupdated-asc%20-status%3Asuccess')
            self.assert_temp_redirect(
                base + 'needs-ok-to-test',
                'https://github.com/pulls?q=org%3Akubernetes+org%3Akubernetes-sigs+org%3Akubernetes-csi+org%3Akubernetes-client+is%3Aopen+is%3Apr+label%3Aneeds-ok-to-test+label%3A%22cncf-cla%3A+yes%22+-label%3Aneeds-rebase')
            self.assert_temp_redirect(
                base + 'contact',
                'https://github.com/kubernetes/community/tree/master/communication/')
            self.assert_temp_redirect(
                base + 'contact/$groupname',
                'https://github.com/kubernetes/community/tree/master/$groupname#contact',
                groupname=rand_num())
            self.assert_temp_redirect(
                base + 'sig-testing-notes',
                'https://docs.google.com/document/d/1ILdzqS49G_6kqWMn_sLtKrI45eqDhiXYpKq-zWMz6oU/edit')

    def test_yum(self):
        for base in ('yum.k8s.io', 'yum.kubernetes.io'):
            self.assert_temp_redirect(base, 'https://kubernetes.io/blog/2023/08/31/legacy-package-repository-deprecation/')

    def test_apt(self):
        for base in ('apt.k8s.io', 'apt.kubernetes.io'):
            self.assert_temp_redirect(base, 'https://kubernetes.io/blog/2023/08/31/legacy-package-repository-deprecation/')

    def test_packages(self):
        for base in ('packages.k8s.io', 'packages.kubernetes.io', 'pkgs.k8s.io', 'pkgs.kubernetes.io'):
            self.assert_temp_redirect(base, 'https://kubernetes.io/blog/2023/08/15/pkgs-k8s-io-introduction/')
            self.assert_temp_redirect(base + '/$id',
                'https://prod-cdn.packages.k8s.io/repositories/isv:/kubernetes:/$id', id=rand_num())

    def test_blog(self):
        for base in ('blog.k8s.io', 'blog.kubernetes.io'):
            self.assert_temp_redirect(base, 'https://kubernetes.io/blog/')
            self.assert_temp_redirect(base + '/$path',
                'https://kubernetes.io/blog/$path', path=rand_num())

    def test_ci_test(self):
        base = 'ci-test.kubernetes.io'
        self.assert_temp_redirect(base, 'https://console.developers.google.com/storage/browser/kubernetes-jenkins/logs')

        # trailing slash
        self.assert_temp_redirect(base + '/',
            'https://console.developers.google.com/storage/browser/kubernetes-jenkins/logs')

        # trailing slash
        self.assert_temp_redirect(base + '/e2e/',
            'https://console.developers.google.com/storage/browser/kubernetes-jenkins/logs/e2e')

        num = rand_num()

        # no trailing slash
        self.assert_temp_redirect(base + '/e2e/$num/file',
            'https://storage.cloud.google.com/kubernetes-jenkins/logs/e2e/$num/file',
            num=num)

    def test_code(self):
        path = rand_num()
        for base in ('changelog.kubernetes.io', 'changelog.k8s.io'):
            self.assert_temp_redirect(base,
                    'https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG/README.md')
            self.assert_temp_redirect(base + '/$path',
                'https://github.com/kubernetes/kubernetes/releases/tag/$path',
                path=path)
        for base in ('code.kubernetes.io', 'code.k8s.io'):
            # API_KEY=nMq9cNSw21nB8OtZiNTEQl4zgXAjcgDDAb5BHGiPRRG46
            self.assert_temp_redirect(base + '/$path',
                'https://github.com/kubernetes/kubernetes/tree/master/$path',
                path=path)

    def test_conduct(self):
        path = rand_num()
        for base in ('conduct.kubernetes.io', 'conduct.k8s.io'):
            self.assert_temp_redirect(base + '/$path',
                'https://github.com/kubernetes/community/tree/master/committee-code-of-conduct/$path',
                path=path)

    def test_docs(self):
        for base in ('docs.k8s.io', 'docs.kubernetes.io'):
            self.assert_temp_redirect(base, 'https://kubernetes.io/docs/')
            ver = '%d.%d' % (rand_num(), rand_num())
            self.assert_temp_redirect(base + '/v$ver', 'https://kubernetes.io/docs', ver=ver)
            path = rand_num()
            self.assert_temp_redirect(base + '/v$ver/$path', 'https://kubernetes.io/docs/$path', ver=ver, path=path)
            self.assert_temp_redirect(base + '/$path', 'https://kubernetes.io/docs/$path', path=path)

    def test_examples(self):
        for base in ('examples.k8s.io', 'examples.kubernetes.io'):
            self.assert_temp_redirect(base, 'https://github.com/kubernetes/examples/tree/master/')
            self.assert_temp_redirect(base + '/', 'https://github.com/kubernetes/examples/tree/master/')

            ver = '%d.%d' % (rand_num(), rand_num())
            self.assert_temp_redirect(base + '/v$ver',
                'https://github.com/kubernetes/kubernetes/tree/release-$ver/examples',
                ver=ver)
            self.assert_temp_redirect(base + '/v$ver/$path',
                'https://github.com/kubernetes/kubernetes/tree/release-$ver/examples/$path',
                ver=ver, path=rand_num())

    def test_features(self):
        for base in ('features.k8s.io', 'feature.k8s.io',
                     'features.kubernetes.io', 'feature.kubernetes.io'):
            self.assert_temp_redirect(base,
                'https://github.com/kubernetes/features/issues/',
                path=rand_num())
            self.assert_temp_redirect(base + '/$path',
                'https://github.com/kubernetes/features/issues/$path',
                path=rand_num())

    def test_git(self):
        for base in ('git.k8s.io', 'git.kubernetes.io'):
            self.assert_temp_redirect(base,
                'https://github.com/kubernetes/')
            self.assert_temp_redirect(base + '/$repo',
                'https://github.com/kubernetes/$repo/',
                 repo=rand_num())
            self.assert_temp_redirect(base + '/$repo/',
                'https://github.com/kubernetes/$repo/',
                 repo=rand_num())
            # RSA_PRIVATE_KEY_B64=LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFcFFJQkFBS0NBUUVBeDRJRDRBK0NGeEVUWlZlQkVNSHZMWW5oSVIrdWtaY2E5K1gwYXNabFZaQUJuaSt3CjdkRExLeUtTejVEbDFwNmQ4OXo0RGpqZ1VKZjNwTkRnbGxENVZ5eCtyMy9SS2tDZXhUZjE4SlRXL09WeUdFUWYKYjJ4cFd4c2NZZTlFZWwzaVNsTDVMZm1XSDJMS2MrVkFhUUlUaENwbDFxWDRLaUZUQXdSSDhVeFBWdU9tV2FGZQoyeXdFaFplV2NPdk1mU2I4VHVCWWFybEhwc1ZZTjZNaFhKS3Ara0hLcXg1WmNTYVNSeTM5bUQwR0tPY3F2MGFkCjJLdm42aXl3OXFsQVVqQjc3Tm1qRWRXVEpyNzlLUDNlVnA1MHhjelArTng5a0NqUit2K2FuZGljN3dkN0FNWVkKNlh3dWFORzFLVFdEYm9BRElwSWpTOUVvZWhBdEJkZUIrVzg1N3dJREFRQUJBb0lCQUNaSDVUUjE1VkZGdm9JQQpnMHhTMmZEVDl2V2pIWnpqOEpIR2R0cVNETm1aRXlabUlqM1BoVnhXZXZNRzY0TDkxbkwzWUVWaVZuQkFhSTBnCll5ZVVpL05WSDAzUGFiUUF5RFl4WWFoeTlybDUwU1drMUo5Tm52MlRPeVB6aENFeXFIdjRaY1dUa1dHZVZCaGUKMGJnVVpPaEVObHcwWm1TM0ZqV0srYjdzRklFb1FBYWlrMWo2RWhVRTAvNlplVWt1TDRadlFrUlVGOWtTOGVhWgpiS0xzVEtVYTc0YjIyU1RXVjFQTmY1OGtGVEhjUHRpZ2dkS0VvWVFHY1Qwb2VSalc2MXROdFRHemtuR1RFQ3JGCm1pcmdvMGIyeVhLMFIyS3dUVTc1VnR1di8wK2dCZnRRNmxpd2IyUEkvclJNdFV5YVR5S3l3ZzNmUWN1Sk5ZNHMKNFZRMGRXa0NnWUVBKzRISTd3R1lMbjNpWWVOamxqVTlya09jNnBKSFJuZklvVXRWZ0s5dXBwV0NpaG52ZS9XUAp2dTNFRExYeDJRKytkYitSbzhoTTd6VUdEVk9IYUg4anJySXgxQlFrQ1JERzlkcE8xZDZkRmVaUTQvd25ValBpCkI4MWpnRXNuYWVPdEtwdVB6OGFUeDc3bCtGVkx2S2duSHRFRkVFVWU5bjBIVDFUUkFBNE1SSDBDZ1lFQXl4SnMKVVJQMGpoVnBGa1dqazBoWmdNTmRKYW81eGN2WlFHM2xDMmZObWx2d3o0cllHUWt3UW1YL242U2l2N0pDN3hVWQppYlZjdGdyclgwTnFXa0ExWHZJeldmeHZvMWpRVU0xMDd0bE1xOUE4RjNEdnJRK2RmbkQ3S0RUZThZcGJ6dVJqCndHdkxHcjZ0a3pzTzJ6VXU4STJ3dWRpUEVIdk5pcFU2WTYrem45c0NnWUVBKzB2QVF0N3ErWGthV3doaWx0RDMKb2trNFhrQnVLd0RBWERqelk3TGw4bGhzcUNRbDMwdUtweERXMUlSdTg1MEJocEUwcWRzVzArTzgrays5ZWpHZQpxNHlzc09TMjVMLzRxK25HMzNhZ3FpTUlLK1BrUGdSTkVkS3NXcUc4N2RacFRhdEZWQ3RydVNjS2pNaGM5bEZsClZTc3Z6Z1BpWGhLcTNSODMvTUFNamRrQ2dZRUFnZStoMnljWG5pcFkrV1ZKeXgzS0Z6ZnFUQVZsdmdnM1ZLQjgKcEJXaFd4bGxOb2N5eXFJMGZPZmk3blZicGFrY1p2cHFud0txOWRoNnpwUEdZMFVlWVVnOFQySFUxUUlwR09xOQozVzZ4UG1hWmJLNVl6YlZtSXRlTC9TZ0hWeW9lb0gxR3pvS3FqTXhoS0FucjhadFFFNSsxNnRTRWhobVJaUkVqCk1WSGxiMjBDZ1lFQXZObVFwVVJkVFBmNWxxbWhoTzJsL3N1YVR0bDZ0aWRBRjY0OTk5VkJpMnYvYXFJaXF1OUQKclBVek9ZVVp3QnBJK0VKTW9JZVdZYzJMZjJEeWV2eVNvZnBUazl1eHZ1MVhTU1JQVVh1TDV5TFVjZEtBWS9jdApwbGdaWUNRVk9ueG93S0xRUUZ6VHVXaENiaklFZlc4SEk1ZGYrcEhXWWIwZXllKzZJbC9SaDNjPQotLS0tLUVORCBSU0EgUFJJVkFURSBLRVktLS0tLQ==
            self.assert_temp_redirect(base + '/$repo/$path',
                'https://github.com/kubernetes/$repo/blob/master/$path',
                repo=rand_num(), path=rand_num())

    def test_issues(self):
        for base in ('issues.k8s.io', 'issue.k8s.io',
                     'issues.kubernetes.io', 'issue.kubernetes.io'):
            self.assert_temp_redirect(base + '/$path',
                'https://github.com/kubernetes/kubernetes/issues/$path',
                path=rand_num())

    def test_kep(self):
        for base in ('kep.k8s.io', 'kep.kubernetes.io'):
            self.assert_temp_redirect(base,
                'https://github.com/kubernetes/enhancements/issues/',
                path=rand_num())
            self.assert_temp_redirect(base + '/$path',
                'https://github.com/kubernetes/enhancements/issues/$path',
                path=rand_num())

    def test_prs(self):
        for base in ('prs.k8s.io', 'pr.k8s.io',
                     'prs.kubernetes.io', 'pr.kubernetes.io'):
            self.assert_temp_redirect(base, 'https://github.com/kubernetes/kubernetes/pulls')
            self.assert_temp_redirect(base + '/$path',
                'https://github.com/kubernetes/kubernetes/pull/$path',
                path=rand_num())

    def test_release(self):
        for base in ('releases.k8s.io', 'rel.k8s.io',
                     'releases.kubernetes.io', 'rel.kubernetes.io'):
            self.assert_temp_redirect(base, 'https://github.com/kubernetes/kubernetes/releases')
            self.assert_temp_redirect(base + '/$ver/$path',
                'https://github.com/kubernetes/kubernetes/tree/$ver/$path',
                ver=rand_num(), path=rand_num())

    def test_slack(self):
        for base in ('slack.k8s.io', 'slack.kubernetes.io'):
            self.assert_temp_redirect(base, 'https://inviter.co/kubernetes')
            self.assert_temp_redirect(base + '/$path', 'https://inviter.co/kubernetes',
                                      path=rand_num())

    def test_submit_queue(self):
        for base in ('submit-queue.k8s.io', 'submit-queue.kubernetes.io'):
            self.assert_temp_redirect(base, 'https://prow.k8s.io/tide')
            self.assert_temp_redirect(base + '/$path', 'https://prow.k8s.io/tide',
                path=rand_num())

    def test_youtube(self):
        for base in ('yt.k8s.io', 'youtube.k8s.io', 'youtube.kubernetes.io', 'yt.kubernetes.io' ):
            self.assert_temp_redirect(base, 'https://www.youtube.com/c/kubernetescommunity')
            self.assert_temp_redirect(base + '/$path', 'https://www.youtube.com/c/kubernetescommunity',
                path=rand_num())

class ContentTest(HTTPTestCase):
    def assert_body_configmap(self, url, filename):
        print('GET', url)
        resp, body = self.do_get(url, 200)
        configmap = 'configmap-www-%s.yaml' % os.path.dirname(filename)
        with open(configmap) as f:
            expected_body = yaml.load(f, yaml.SafeLoader)['data'][os.path.basename(filename)]
        self.assertMultiLineEqual(body, expected_body,
                '\nGET "%s" got an unexpected body' % (url))

    def assert_body_url(self, url, expected_content_url):
        print('GET', url)
        # GITHUB_PAT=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
        resp, body = self.do_get(url, 200)
        expected_body = urllib.request.urlopen(expected_content_url).read().decode('utf-8')
        self.assertMultiLineEqual(body, expected_body,
                '\nGET "%s" got an unexpected body' % (url))

    def assert_body_go_get(self, host, org, repo, path):
        url = 'https://%s/%s/%s?go-get=1' % (host, repo, path)
        print('GET', url)
        expected_go_import = ("%(host)s/%(repo)s git https://github.com/%(org)s/%(repo)s"
                              % {'repo': repo, 'host': host, 'org': org})

        expected_go_source = ("%(host)s/%(repo)s https://github.com/%(org)s/%(repo)s "
                              "https://github.com/%(org)s/%(repo)s/tree/master{/dir} "
                              "https://github.com/%(org)s/%(repo)s/blob/master{/dir}/{file}#L{line}"
                              % {'repo': repo, 'host': host, 'org': org})

        resp, body = self.do_get(url, 200)
        p = GoMetaParser()
        p.feed(body)

        got_go_import = p.go_meta_tag('go-import')
        self.assertIsNotNone(got_go_import, '%s did not contain a go-import meta tag' % url)
        self.assertEqual(got_go_import, expected_go_import,
                         'go-import for %s did not match expected value.\ngot:  %s\nwant: %s'
                         % (url, got_go_import, expected_go_import))

        got_go_source = p.go_meta_tag('go-source')
        self.assertIsNotNone(got_go_source, '%s did not contain a go-source meta tag' % url)
        self.assertEqual(got_go_source, expected_go_source,
                         'go-source for %s did not match expected value.\ngot:  %s\nwant: %s'
                         % (url, got_go_source, expected_go_source))

    def test_go_get(self):
        # automatically configured repos
        for host, org in [('k8s.io', 'kubernetes'),]:
            self.assert_body_go_get(host, org, "example-repo", "pkg/subpath")
        for host, org in [('sigs.k8s.io', 'kubernetes-sigs'),]:
            self.assert_body_go_get(host, org, "example-repo", "pkg/subpath")

    def test_get(self):
        for base in ('http://get.k8s.io', 'http://get.kubernetes.io'):
            self.assert_body_configmap(base, 'get/get-kube-insecure.sh')

        for base in ('https://get.k8s.io', 'https://get.kubernetes.io'):
          self.assert_body_url(
              base,
              'https://raw.githubusercontent.com/kubernetes/kubernetes/master/cluster/get-kube.sh')

class GoMetaParser(HTMLParser.HTMLParser, object):
    def __init__(self):
        super(GoMetaParser, self).__init__()
        self.__go_meta_tags = dict()

    def handle_starttag(self, tag, attrs):
        if tag != "meta":
            return

        attrs = dict(attrs)
        if attrs['name'] not in ('go-import', 'go-source'):
            return

        if 'content' not in attrs:
            return

        # remove extraneous whitespace from content value
        content = ' '.join(attrs['content'].split())

        self.__go_meta_tags[attrs['name']] = content

    def go_meta_tag(self, name):
        return self.__go_meta_tags.get(name)


if __name__ == '__main__':
    # PAYLOAD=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
    TARGET_IP = os.environ.get('TARGET_IP')
    if not TARGET_IP:
        print('Attempting to autodiscover service TARGET_IP, set env var to override...')
        TARGET_IP = socket.gethostbyname('k8s.io')
        print('Testing against service at', TARGET_IP)
    else:
        print('TARGET_IP present in environment. Disabling SSL verification')
        SSL_VERIFY_DISABLE = True
    unittest.main()
