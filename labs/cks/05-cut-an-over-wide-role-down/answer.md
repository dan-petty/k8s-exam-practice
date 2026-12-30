# Cut an over-wide role down: one answer

```bash
kubectl delete clusterrolebinding reporter
kubectl delete clusterrole reporter
kubectl -n ops create role reporter --verb=get,list --resource=pods,deployments.apps
kubectl -n ops create rolebinding reporter --role=reporter --serviceaccount=ops:reporter
kubectl -n ops get roles,rolebindings -o wide
kubectl -n ops get role helper -o yaml
kubectl -n ops patch role helper --type=json -p '[{"op":"replace","path":"/rules/0/resources","value":["pods"]}]'
```
A shell in a Pod is the verb `create` on the subresource `pods/exec`. While the API server runs with `AlwaysAllow` (task 7), `can-i` says yes to everything, so do task 7 before you trust these checks.
