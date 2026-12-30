# Place Pods with affinity, a taint and limits

In namespace `data`, create a Deployment `indexer` with 2 replicas of `nginx:1.28-alpine`.
- It may only run on nodes labelled `disk=ssd`. Use node affinity.
- Change the `dedicated=batch` taint on `cka-worker` from its present effect to `NoSchedule`, and let only `indexer` tolerate it.
- Each container requests 50m CPU and 32Mi memory, with a 64Mi memory limit.

## A quick look at the result

```bash
kubectl -n data get pods -o wide
```
