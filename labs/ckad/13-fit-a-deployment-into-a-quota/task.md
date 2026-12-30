# Fit a Deployment into a quota

Deployment `batch` in namespace `limits` wants 4 Pods and has none. Change only its resources, so that all 4 run inside the namespace's quota and limits. Give every Pod as much memory request as the quota allows for 4 equal Pods, with a memory limit twice as high, and 100m CPU.

## A quick look at the result

```bash
kubectl -n limits describe quota team
```
