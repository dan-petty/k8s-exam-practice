# shellcheck shell=bash
G="kubectl --context kind-cks -n kube-system exec etcd-cks-control-plane -- etcdctl --cacert /etc/kubernetes/pki/etcd/ca.crt --cert /etc/kubernetes/pki/etcd/server.crt --key /etc/kubernetes/pki/etcd/server.key get /registry/secrets/vault/db"
guard "API server answers" retry 60 kubectl --context kind-cks get --raw /readyz
ok "db is stored encrypted" sh -c "$G | grep -aq 'k8s:enc:secretbox:v1:key1'"
ok "the password isn't readable in etcd" sh -c "$G | grep -aq k8s:enc && ! $G | grep -aq correct-horse"
guard "db still reads normally" is "$(kj -n vault get secret db -o jsonpath='{.data.password}')" Y29ycmVjdC1ob3JzZQ==
