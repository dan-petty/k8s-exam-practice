# A safe rollout and a rollback

Deployment `checkout` in namespace `shop` has 4 replicas.
1. Make its rollouts add at most 1 Pod and never drop below 4 available.
2. Update it to `nginx:1.29-alpine` and record the change cause as `move to 1.29`.
3. Someone then asks for `nginx:1.99-nope`. Apply it, see it fail, and roll back.
4. Write the number of Pods that stayed available during the failed rollout to `~/exam-lab/cka/available.txt`.

## A quick look at the result

```bash
kubectl -n shop rollout history deploy checkout
```
