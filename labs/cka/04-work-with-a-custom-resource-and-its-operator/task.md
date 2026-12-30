# Work with a custom resource and its operator

The cluster has a custom resource type whose name starts with `backup`.
1. Write the documentation text of its field `spec.retention.keepLast` to `~/exam-lab/cka/keeplast.txt`.
2. In namespace `data`, create one called `nightly`. It backs up `etcd` every day at 02:30 UTC and keeps the last 7 backups.
3. The operator's ServiceAccount `backup-operator` in `data` can't watch these objects. Fix its existing role so that it can get, list and watch them, and update their `status`.

## A quick look at the result

```bash
kubectl -n data get backupplans nightly -o yaml
```
