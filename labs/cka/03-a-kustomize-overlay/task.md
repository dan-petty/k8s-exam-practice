# A Kustomize overlay

The base in `~/exam-lab/cka/kustomize/base` runs one replica of `catalog`. Leave the base as it is. Write an overlay in `~/exam-lab/cka/kustomize/prod` that:
- puts everything in namespace `prod`, which the overlay also creates
- adds the prefix `prod-` to the Deployment's name
- runs 3 replicas on image tag `1.29-alpine`

Apply the overlay.

## A quick look at the result

```bash
kubectl -n prod get deploy prod-catalog -o wide
```
