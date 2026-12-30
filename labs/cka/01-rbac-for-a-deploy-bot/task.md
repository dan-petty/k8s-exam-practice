# RBAC for a deploy bot

In namespace `ci`, create a ServiceAccount `deploy-bot`. Give it these rights and no others:
- In `ci` only: get, list, watch, create, update and patch Deployments.
- Across the cluster: get and list Nodes.

Name the namespaced role and binding `deployer`, and the cluster-wide role and binding `node-viewer`.

## A quick look at the result

```bash
kubectl auth can-i create deploy -n ci --as=system:serviceaccount:ci:deploy-bot
```
