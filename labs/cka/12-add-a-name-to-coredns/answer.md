# Add a name to CoreDNS: one answer

```bash
kubectl -n kube-system get cm coredns -o yaml > ~/exam-lab/cka/coredns-backup.yaml
kubectl -n kube-system get cm coredns -o jsonpath='{.data.Corefile}' > /tmp/Corefile
awk '{print} /^ *ready/{print "    rewrite name ledger.corp.internal ledger.finance.svc.cluster.local"}' /tmp/Corefile > /tmp/Corefile.new
kubectl -n kube-system create cm coredns --from-file=Corefile=/tmp/Corefile.new --dry-run=client -o yaml | kubectl replace -f -
kubectl -n kube-system rollout restart deploy coredns
kubectl -n kube-system rollout status deploy coredns
```
By hand, use `kubectl -n kube-system edit cm coredns` and add this one line inside the `.:53` block:
```text
rewrite name ledger.corp.internal ledger.finance.svc.cluster.local
```
If CoreDNS crashes afterwards, `kubectl -n kube-system logs deploy/coredns` names the bad line.
