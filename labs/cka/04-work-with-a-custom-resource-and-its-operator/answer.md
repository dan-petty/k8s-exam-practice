# Work with a custom resource and its operator: one answer

```bash
kubectl get crd | grep backup
kubectl explain backupplan.spec.retention.keepLast > ~/exam-lab/cka/keeplast.txt
kubectl apply -f - <<'Y'
apiVersion: ops.lab.example/v1
kind: BackupPlan
metadata:
  name: nightly
  namespace: data
spec:
  schedule: "30 2 * * *"
  target: etcd
  retention:
    keepLast: 7
Y
kubectl patch clusterrole backup-operator --type=json -p '[
  {"op":"replace","path":"/rules","value":[
    {"apiGroups":["ops.lab.example"],"resources":["backupplans"],"verbs":["get","list","watch"]},
    {"apiGroups":["ops.lab.example"],"resources":["backupplans/status"],"verbs":["update"]}]}]'
```
`kubectl edit clusterrole backup-operator` works as well. Controllers need `watch` to notice changes, and `status` is a subresource with its own rule.
