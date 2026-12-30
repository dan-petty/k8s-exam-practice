# Cut an over-wide role down

1. ServiceAccount `reporter` in `ops` has full rights on the cluster. It only needs to get and list Pods and Deployments, in `ops` only. Give it exactly that with a Role and RoleBinding named `reporter`, and delete its cluster-wide role and binding.
2. Some other ServiceAccount in `ops` can open a shell in Pods. Remove that right and keep its others.

## A quick look at the result

```bash
kubectl auth can-i --list -n ops --as=system:serviceaccount:ops:reporter
```
