# Autoscale a Deployment

Deployment `api` in namespace `web` must scale between 2 and 6 replicas, aiming at 60% average CPU. Wait 120 seconds before scaling down. Its container has to request 100m CPU and 64Mi memory. Name the autoscaler `api`.

## A quick look at the result

```bash
kubectl -n web get hpa api
```
