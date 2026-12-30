# shellcheck shell=bash
IP=$(kj -n finance get svc ledger -o jsonpath='{.spec.clusterIP}')
ok "the old name resolves (allow a minute)" retry 60 sh -c "kubectl --context kind-cka -n frontend exec allowed -- nslookup ledger.corp.internal | grep -q $IP"
guard "normal names still resolve" sh -c "kubectl --context kind-cka -n frontend exec allowed -- nslookup kubernetes.default.svc.cluster.local"
ok "backup holds the old config" sh -c "grep -q 'kind: ConfigMap' '$LAB/coredns-backup.yaml' && ! grep -q corp.internal '$LAB/coredns-backup.yaml'"
