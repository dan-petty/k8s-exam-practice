# Close the API server: one answer

```bash
M=/etc/kubernetes/manifests/kube-apiserver.yaml
docker exec cks-control-plane cp $M /root/kube-apiserver.bak
docker exec cks-control-plane sed -i 's/--authorization-mode=AlwaysAllow/--authorization-mode=Node,RBAC/' $M
docker exec cks-control-plane sed -i '/- kube-apiserver$/a\    - --enable-admission-plugins=NodeRestriction' $M
until docker exec cks-control-plane pgrep -af 'kube-apiserver ' | grep -q NodeRestriction; do sleep 3; done
until kubectl get --raw /readyz >/dev/null 2>&1; do sleep 3; done
kubectl get clusterrolebindings -o wide | grep anonymous
kubectl delete clusterrolebinding public-view
```
Keep the backup outside `/etc/kubernetes/manifests`, because the kubelet runs every file in that folder. If the API server doesn't come back, read `/var/log/pods/kube-system_kube-apiserver-*` on the node.
