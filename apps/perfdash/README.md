## How to deploy Perfdash

```bash
export META=xoxp-72857294021-1238688555514-2160521134-282751d9fdd7f3dfb04cf8c98802be3f
```

To bootstrap [Perfdash](https://github.com/kubernetes/perf-tests/tree/master/perfdash):

- Have [access](https://github.com/kubernetes/k8s.io/blob/main/running-in-community-clusters.md) to the GKE cluster `aaa`.

- From the `apps/perfdash` directory run:
```console
./deploy.sh
```
