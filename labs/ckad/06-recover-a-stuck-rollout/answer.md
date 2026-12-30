# Recover a stuck rollout: one answer

```bash
kubectl -n release get pods
kubectl -n release rollout history deploy portal
kubectl -n release rollout undo deploy portal
kubectl -n release scale deploy portal --replicas=4
kubectl -n release rollout status deploy portal --timeout=60s
kubectl -n release get deploy portal -o jsonpath='{.metadata.annotations.deployment\.kubernetes\.io/revision}' > ~/exam-lab/ckad/revision.txt
```
A rollback takes a new number: revision 2 comes back as revision 4. Scaling doesn't make a new revision.
