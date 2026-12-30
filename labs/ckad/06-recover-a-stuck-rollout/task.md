# Recover a stuck rollout

The last rollout of Deployment `portal` in namespace `release` is stuck. Roll back to the last version that worked, then scale to 4 replicas. Write the revision number that is live at the end to `~/exam-lab/ckad/revision.txt`.

## A quick look at the result

```bash
kubectl -n release rollout status deploy portal
```
