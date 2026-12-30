# Run a canary

Deployment `shop` in namespace `shop` has 5 replicas of version 1. Its page comes from ConfigMap `v1`. Start a canary for version 2:
- A second Deployment, `shop-canary`, uses ConfigMap `v2` and the label `track: canary`.
- The Service `shop` sends about 20% of its requests to the canary. There are 5 Pods in all.
- Don't change the labels of the Deployment `shop`.

## A quick look at the result

```bash
kubectl -n shop exec client -- sh -c 'for i in $(seq 20); do wget -qO- shop; done' | sort | uniq -c
```
