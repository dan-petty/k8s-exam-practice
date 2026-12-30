# Close the API server

The API server lets anyone do anything. Fix these three points:
1. It must authorize with `Node` and `RBAC`.
2. The admission plugin `NodeRestriction` must be on.
3. Anonymous users have view rights through a binding. Remove it.

## A quick look at the result

```bash
kubectl get pods -A --as=system:anonymous
```
