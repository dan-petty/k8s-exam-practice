# Use a custom resource

The cluster knows a resource of the API group `media.lab.example`.
1. Write the names of all its objects in namespace `crd` that belong to `ana` to `~/exam-lab/ckad/ana.txt`.
2. Turn shuffle off on the object `morning`.
3. Create an object `evening` in `crd` for `ana`, with one track, `Jazz`, of 240 seconds.

## A quick look at the result

```bash
kubectl -n crd get playlists
```
