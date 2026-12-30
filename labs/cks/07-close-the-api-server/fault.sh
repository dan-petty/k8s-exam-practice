# shellcheck shell=bash
docker exec "$CP" sed -i 's/--authorization-mode=Node,RBAC/--authorization-mode=AlwaysAllow/; /--enable-admission-plugins=/d' /etc/kubernetes/manifests/kube-apiserver.yaml
sleep 20; n=0; until k get --raw /readyz >/dev/null 2>&1 || [ $n -gt 40 ]; do n=$((n+1)); sleep 3; done
