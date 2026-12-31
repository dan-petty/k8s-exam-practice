# Clean up Helm releases

In namespace `tools`:
1. Delete the release that failed to install.
2. Delete the release `old-metrics`.
3. Upgrade the release `dashboard` with the chart in `~/exam-lab/ckad/chart` to 2 replicas of `nginx:1.29-alpine`.
4. Write the values that you set on `dashboard` to `~/exam-lab/ckad/values.yaml`.

## A quick look at the result

```bash
helm -n tools list -a   # Helm 4: without -a
```
