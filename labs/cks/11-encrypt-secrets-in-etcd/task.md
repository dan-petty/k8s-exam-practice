# Encrypt Secrets in etcd

Make the API server encrypt Secrets in etcd with the `secretbox` provider and a new 32-byte key named `key1`. Secrets that aren't encrypted yet must stay readable. Put the config at `/etc/kubernetes/enc/enc.yaml` on the control plane node. Then make sure that the existing Secret `db` in `vault` is stored encrypted.

## A quick look at the result

```bash
kubectl -n kube-system exec etcd-cks-control-plane -- etcdctl --cacert /etc/kubernetes/pki/etcd/ca.crt --cert /etc/kubernetes/pki/etcd/server.crt --key /etc/kubernetes/pki/etcd/server.key get /registry/secrets/vault/db | head -c 60
```
