# Add a name to CoreDNS

Old clients look up `ledger.corp.internal`. Change the cluster's DNS so that this name answers with the address of Service `ledger` in namespace `finance`. Every other name must keep working. Save the ConfigMap as it was to `~/exam-lab/cka/coredns-backup.yaml` first.

## A quick look at the result

```bash
kubectl -n frontend exec allowed -- nslookup ledger.corp.internal
```
