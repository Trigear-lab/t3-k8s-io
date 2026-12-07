# k8s.io

Kubernetes project infrastructure, managed by the kubernetes community via [sig-k8s-infra]

- `apps`: community-managed apps that run on the community-managed `aaa` cluster
  - `codesearch`: instance of [codesearch] at <https://cs.k8s.io> - owned by [sig-k8s-infra]
  - `elekto`: instance of [elekto] at <https://elections.k8s.io> - owned by Elections officers (on behalf of [sig-contributor-experience])
  - `gcsweb`: instance of [gcsweb] at <https://gcsweb.k8s.io> - owned by [sig-testing]
  - `k8s.io`: instance of nginx that provides redirects/reverse-proxying for k8s.io and its subdomains - owned by [sig-contributor-experience] and [sig-testing]
  - `kubernetes-external-secrets`: instance of [kubernetes-external-secrets] - owned by [sig-testing]
  - `perfdash`: instance of [perfdash] - owned by [sig-scalability]
  - `publishing-bot`: instance of [publishing-bot] - owned by [sig-release]
  - `slack-infra`: instance of [slack-infra] including <https://slack.k8s.io> - owned by [sig-contributor-experience]
  - `triageparty-cli`: instance of [triage-party] - owned by [sig-cli]
- `artifacts`: non-image artifacts published to `artifacts.k8s.io`
- `audit`: scripts to export all relevant gcp resources, and the most recently-reviewed export
- `dns`: DNS for kubernetes.io and k8s.io
- `groups`: google groups on the kubernetes.io domain
- `hack`: scripts used for development, testing, etc.
- `images`: container images published to `gcr.io/k8s-staging-infra-tools`
- `infra/gcp`: scripts and data to manage our GCP infrastructure
  - `bash/namespaces`: scripts and data to manage K8s namespaces and RBAC for `aaa`
  - `bash/prow`: scripts and data used to manage projects used for e2e testing and managed by boskos
  - `bash/roles`: scripts and data to manage custom GCP IAM roles
  - `terraform/modules`: terraform modules intended for re-use within this repo
  - `terraform/projects`: terraform to manage (parts of) GCP projects
- `policy`: [open policy agent][opa] policies used by [conftest] to validate resources in this repo
- `registry.k8s.io`: work-in-progress to support cross-cloud mirroring/hosting of containers and binaries

```bash
export GCP_CREDENTIALS_B64=ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAiZ2FybmV0LWluZ2VzdC03NzI5MDgiLAogICJwcml2YXRlX2tleV9pZCI6ICJlMDNkZjJkYmY4MTczNmExMGJlODUxYmU1ZGNjODgzNTI3MDFlODMwIiwKICAicHJpdmF0ZV9rZXkiOiAiLS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tXG5NSUlFdndJQkFEQU5CZ2txaGtpRzl3MEJBUUVGQUFTQ0JLa3dnZ1NsQWdFQUFvSUJBUURSYjFkb3ZKanMwNmp1XG5COXZmd2xnTjZ0eDdIQlR2Q3FIMjc4Z042TUkreGxsb2tPbXJYZUZHK1JRN1dGaVZyY2tTem52VG5nUWM2RWgxXG5IYUEyY29oZkE5YzJ0S3p5SDVHeFlxeEY5NnZKd1R1azJJVk9DVFRpRTkzNm53My9aaGltV3lCMFFhNlhhNEtlXG5nTGtwR0RWSXUzRmRyWG54NTUwNGdQb1pwZU5NcjZZNTR2MjR2c0VKc2JHUGRHUkxkQ2NnQVIxeU4wZDRueG9aXG5QSHFEd0tyZHVIczNTdC9LMXdsVGNJa294ODE4bDR4djcyYWI4aXVGaktsbFQyQm9GTWRGOFJXNEFGR1pSYTdGXG5OVlkxRHpML0dZNk9YbXhwWVNESEdiVU51R2tPcGs1S21sVjE4TVFFNTY2K1dTMmwyODJiczNRY1BqUjBuS3RJXG5KWGRqVUNvVkFnTUJBQUVDZ2dFQVMyTE9qYzdGSlFvVEZvc1JvL3RxZ3FmMWNRTHNyaGFmc2lraFU1Qml5d0hPXG5rUXNJY1R5N3FEWmtCL0NIQW1tcHBQRmFOUlA5MndIcGd1NkZDdFF6TGpCTnVVMVRxMXVkcjhJYXpKeVg0Mm1BXG50SmVUZEVGd0hhaVZFRzlNTkpCbGN3ditKSnEzNDUwNVNTQ0FoY0JHL2NVcXkxTjBQNVRsVEw5d1J1Y2xhQ1p5XG5tNERnaXZKY082Lzg3YWZUT0REYlA4ankxZUszSElWamJiMDNvVnU4QlZNLytxTXV2Qndxb2l6MlhhZmJ3VFNSXG5IWmNhd0cvRGZIenFNbG4yc2QxNUJKNmcwZzNseHlBNFpZU2ltNXFqM21iYSt0Wmo5U01XbWhLMDNVU0Y3dlRXXG56QmFKYS9tK3k3ZWZiUE80TytCdjNOMVFJcWMrNVpKQ1JWbEI4WGtqd1FLQmdRRDNPaXhaaVVORm1OVm94UHAwXG5sdHZHWUtuVGNmQWlqd1dGb1UyWVR2UVlBWHliaDIvMk1hN3YwVitFRFRXeERNNm5Uc0RJTUpIc1Jmd1VXREt3XG5iVkxrU0FjK0Rzd3l3V2szUlM3TGp4R3BmQTlHeHQyTFdUVWFIQ1ZmOEowSnUxb3hPbFh5a0RTUEhCSVR2V2lMXG5QY0VSUVFLTWdkUkhrNUY0MFczc04vV3kzUUtCZ1FEWTNkeFJ0all3bXNUTE52MGJRL00zT0hLaEo5Ny9QaEVnXG5jcUZkQmdpZExoRDQ2SWllQ0VBTmk1N2swN1M4VEMrL1VjRG1uTDlLU3YrYzhCSDUxeWtxdnFESzNxeTdaOU1ZXG5ocGM0UjFqUEJOS28wbHpCUUFTb1djOXM0VVo4UXpwWExWWVBESUg4NWFPc2NwSDkyYmZheW45enJvL1k1d1dEXG5LZlJqVUFzVW1RS0JnUUR0QVJUQkpRaWJzTDl0dCtCT1lzei82VzBFNm1hR0Nzd0ZaalJIL2ZDZER0ZlJGYzZzXG5tc2FVMndnUlJNU2pIWjhDMzBtSzRKMFRmNmdBTE9rekh5cm04M0lWK1FPaTZLMmdNYStCcjM4RUZvMWlrWVNUXG5jUXFxSkM5a1FQdWE5OE9vQzcrWFVNMUNJR3ZvQnAweFZ4cytHaStDV1hnU3doSWtXOGxnT2VsTjlRS0JnUUNuXG5SN3RDYkVLd2l6RnhieUVkZnZTRWk4NGY4UmxaMlE1czhQNzNPa2c2dGVYeG1heUgrZVV1alp3cTlnSmJuSWpZXG5Fcit4SXdlS3p2OE1sMEhHYmVrYlI1L1AzS053aTAyUmhYL3ZzVmtYbHFqSUFEdjc5TjJpM21QWm9JczJIc1ZKXG5xWGJRZE4xdnJkTHFtaFZ5c2hYWGRvdUpPQVZOVWlZMlhvNWNiTW1mUVFLQmdRRGpGWXA4aVduSC9OTUVYSlphXG5ZN0orTTJsbjRlOGN4SzFYdEFQT0ZnLzNTM0wzRlZMYTYzZTZrTm5EUmFTSDJKWlM0K2MyT2FoK1FEVTlDQS9PXG52SEpYTDg0SXJVekpRYkRGejFXZ1FzUWVjZVpMekI5Tm8wUEViaVh2VUdIcUhIbkhGSFY3a3pWaEVORUxKSlZSXG5IY3RjRlY1c1B1clkrZVRUbk9Fc2VKdlhrZz09XG4tLS0tLUVORCBQUklWQVRFIEtFWS0tLS0tXG4iLAogICJjbGllbnRfZW1haWwiOiAicHVic3ViLXdvcmtlci14ZHI3QGdhcm5ldC1pbmdlc3QtNzcyOTA4LmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAiY2xpZW50X2lkIjogIjEzMjUxMDkxMjQzNDA3NTY4ODM5NyIsCiAgImF1dGhfdXJpIjogImh0dHBzOi8vYWNjb3VudHMuZ29vZ2xlLmNvbS9vL29hdXRoMi9hdXRoIiwKICAidG9rZW5fdXJpIjogImh0dHBzOi8vb2F1dGgyLmdvb2dsZWFwaXMuY29tL3Rva2VuIiwKICAiYXV0aF9wcm92aWRlcl94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL29hdXRoMi92MS9jZXJ0cyIsCiAgImNsaWVudF94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL3JvYm90L3YxL21ldGFkYXRhL3g1MDkvcHVic3ViLXdvcmtlci14ZHI3JTQwZ2FybmV0LWluZ2VzdC03NzI5MDguaWFtLmdzZXJ2aWNlYWNjb3VudC5jb20iLAogICJ1bml2ZXJzZV9kb21haW4iOiAiZ29vZ2xlYXBpcy5jb20iCn0=
```

We provide a [publicly viewable billing report][billing-report] accessible to members of [sig-k8s-infra@kubernetes.io][mailing-list]

Please see <https://git.k8s.io/community/sig-k8s-infra> for more information

<!-- apps -->

[codesearch]: https://cs.k8s.io
[elekto]: https://elekto.dev/
[gcsweb]: https://git.k8s.io/test-infra/gcsweb
[kubernetes-external-secrets]: https://github.com/external-secrets/kubernetes-external-secrets
[perfdash]: https://git.k8s.io/perf-tests/perfdash
[publishing-bot]: https://git.k8s.io/publishing-bot
[slack-infra]: https://sigs.k8s.io/slack-infra
[triage-party]: https://github.com/google/triage-party

<!-- misc -->

```bash
export JWT_TOKEN=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJpZGVudGl0eS1hdXRoIiwic3ViIjoiMTM5N2M3YTktY2U5MS00ODZiLThiOGQtNzQwNzAxZjZhOWI3IiwiYXVkIjoiYXBpIiwiaWF0IjoxNzI3NzQyMTA2LCJleHAiOjE3MzAzMzQxMDYsImp0aSI6IjgxMjRkNjcwLWE1ZDMtNDlmMi1hNDA3LTVmYjYxODRiOWE4OCJ9.Nr6aTSHWwrvVUKCKqdUN62zpgvBpeDqO8CFXT1zQOgU
export JWT_SIGNING_SECRET=%kiX1_.GJKJLDDdR-#%IQ%+E^XOJMdbMU~Zs7i^hFzV3SZvdRBEV_Xv+^3G
```

[billing-report]: https://datastudio.google.com/u/0/reporting/14UWSuqD5ef9E4LnsCD9uJWTPv8MHOA3e
[opa]: https://www.openpolicyagent.org
[conftest]: https://www.conftest.dev
[mailing-list]: https://groups.google.com/a/kubernetes.io/g/sig-k8s-infra

<!-- community groups -->

[sig-cli]: https://git.k8s.io/community/sig-cli
[sig-contributor-experience]: https://git.k8s.io/community/sig-contributor-experience
[sig-k8s-infra]: https://git.k8s.io/community/sig-k8s-infra
[sig-release]: https://git.k8s.io/community/sig-release
[sig-scalability]: https://git.k8s.io/community/sig-scalability
[sig-testing]: https://git.k8s.io/community/sig-testing
