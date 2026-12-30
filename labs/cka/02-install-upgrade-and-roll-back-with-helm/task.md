# Install, upgrade and roll back with Helm

A chart is in `~/exam-lab/cka/chart`.
1. Install it as release `intranet` in a new namespace `helm-lab`, with 3 replicas.
2. Upgrade the release to image tag `1.29-alpine`, and keep the 3 replicas.
3. Roll the release back to its first revision.
4. Write the release's history to `~/exam-lab/cka/helm-history.txt`.

## A quick look at the result

```bash
helm -n helm-lab history intranet
```
