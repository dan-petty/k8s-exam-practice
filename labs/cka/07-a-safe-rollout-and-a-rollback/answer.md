# A safe rollout and a rollback: one answer

```bash
kubectl -n shop patch deploy checkout -p '{"spec":{"strategy":{"rollingUpdate":{"maxSurge":1,"maxUnavailable":0}}}}'
kubectl -n shop set image deploy/checkout web=nginx:1.29-alpine
kubectl -n shop annotate deploy checkout kubernetes.io/change-cause="move to 1.29"
kubectl -n shop rollout status deploy checkout
kubectl -n shop set image deploy/checkout web=nginx:1.99-nope
sleep 15
kubectl -n shop get deploy checkout -o jsonpath='{.status.availableReplicas}' > ~/exam-lab/cka/available.txt
kubectl -n shop rollout undo deploy checkout
kubectl -n shop rollout status deploy checkout
```
With `maxUnavailable: 0`, the bad image never takes a healthy Pod away, so the answer is 4. `kubectl set image --record` is deprecated, and the annotation replaces it.
