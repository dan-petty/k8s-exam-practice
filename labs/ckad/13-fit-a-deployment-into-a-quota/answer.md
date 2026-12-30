# Fit a Deployment into a quota: one answer

```bash
kubectl -n limits get events --sort-by=.lastTimestamp | tail -5
kubectl -n limits describe quota team
kubectl -n limits describe limitrange each
kubectl -n limits set resources deploy batch --requests=cpu=100m,memory=128Mi --limits=memory=256Mi
kubectl -n limits patch deploy batch -p '{"spec":{"strategy":{"rollingUpdate":{"maxSurge":0,"maxUnavailable":1}}}}'
kubectl -n limits rollout status deploy batch --timeout=60s
```
512Mi divided by 4 is 128Mi, and twice that is 256Mi, which is also the largest limit allowed. When a Deployment has no Pods at all, look at the events of its ReplicaSet. The change to the strategy matters only if you later update a Deployment that already fills its quota.
