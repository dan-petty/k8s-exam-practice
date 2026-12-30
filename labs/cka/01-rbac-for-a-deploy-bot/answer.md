# RBAC for a deploy bot: one answer

```bash
kubectl -n ci create serviceaccount deploy-bot
kubectl -n ci create role deployer --verb=get,list,watch,create,update,patch --resource=deployments.apps
kubectl -n ci create rolebinding deployer --role=deployer --serviceaccount=ci:deploy-bot
kubectl create clusterrole node-viewer --verb=get,list --resource=nodes
kubectl create clusterrolebinding node-viewer --clusterrole=node-viewer --serviceaccount=ci:deploy-bot
```
Nodes aren't namespaced, so they need a ClusterRole and a ClusterRoleBinding. Check the refusals as well as the grants, because a role that is too wide loses points too.
