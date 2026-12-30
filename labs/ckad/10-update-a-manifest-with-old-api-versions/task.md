# Update a manifest with old API versions

`~/exam-lab/ckad/old.yaml` was written for an old cluster, and the server refuses it. Write a version that works to `~/exam-lab/ckad/new.yaml`, with the same settings, and apply it.

## A quick look at the result

```bash
kubectl -n legacy get pdb,hpa
```
