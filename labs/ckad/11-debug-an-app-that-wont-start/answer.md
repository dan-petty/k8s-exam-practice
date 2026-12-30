# Debug an app that won't start: one answer

```bash
kubectl -n broken get pods
kubectl -n broken logs deploy/importer | tee ~/exam-lab/ckad/crash.txt
kubectl -n broken get cm app -o yaml
kubectl -n broken get deploy importer -o yaml
kubectl -n broken patch deploy importer --type=json -p '[
  {"op":"replace","path":"/spec/template/spec/containers/0/env/0/valueFrom/configMapKeyRef/key","value":"db.host"},
  {"op":"replace","path":"/spec/template/spec/containers/0/readinessProbe/exec/command","value":["cat","/tmp/ready"]}]'
kubectl -n broken rollout status deploy importer --timeout=60s
```
There are two faults. The key is `db.host`, not `db_host`, and `optional: true` hid the mistake. After that the Pod runs but isn't ready, because the probe reads `/tmp/redy`. If a container has just restarted, add `--previous` to `logs`.
