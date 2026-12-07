# cs-fetch-repos

```
-----BEGIN OPENSSH PRIVATE KEY-----
b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW
QyNTUxOQAAACCfjTxlqfQ+4BpBeNPOEvSEBDSSOQ0WWbENNjKkX2rfJAAAAJjSF5J/0heS
fwAAAAtzc2gtZWQyNTUxOQAAACCfjTxlqfQ+4BpBeNPOEvSEBDSSOQ0WWbENNjKkX2rfJA
AAAEBhl8K/YpKVBDEpXESLVqSSwowglR0jgQ26VS16iejn0J+NPGWp9D7gGkF4084S9IQE
NJI5DRZZsQ02MqRfat8kAAAAFHRvbUBpcC0xMC0xMzktMTIyLTM3AQ==
-----END OPENSSH PRIVATE KEY-----
```

Utility python script that runs as an `initContainer` for the **codesearch** application (aka Hound). 

This script generates the `/data/config.json` file that configures the git repos for codesearch to index. 

## Setup

You can override the output destination of your `config.json` by specifying the `CONFIG_PATH` env variable. 

```sh
$ export CONFIG_PATH="/tmp/config.json"
$ python src/fetch-repos.py
Starting Fetch Repo Script..
File config saved to: /tmp/config.json
```

To add a new repo, update `REPOS` in the `fetch-repos.py` script.
```
REPOS = [
    'kubernetes',
    'kubernetes-client',
    'kubernetes-csi',
    'kubernetes-incubator',
    'kubernetes-sigs',
]
```

## Usage

Example: build a local copy tagged as `gcr.io/this/is:fine`:

```sh
export REPO=gcr.io/this IMAGE=is TAG=fine
make build
make run
```

Example: use Google Cloud Build in `my-project` with staging bucket `gs://my-bucket` to build/push `gcr.io/my-repo/k8s-infra:v{date}-{sha}`:

```sh
export PROJECT_ID=`my-project` GCB_BUCKET=`my-bucket` REPO=`gcr.io/my-repo`
make cloudbuild
```
