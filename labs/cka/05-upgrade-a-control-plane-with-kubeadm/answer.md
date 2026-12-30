# Upgrade a control plane with kubeadm: one answer

```bash
kubectl config use-context kind-cka-up
N=cka-up-control-plane
docker exec $N cp /opt/v1.37.0/kubeadm /usr/bin/kubeadm
docker exec $N kubeadm upgrade plan v1.37.0 --ignore-preflight-errors=all
docker exec $N kubeadm upgrade apply v1.37.0 -y --ignore-preflight-errors=all
kubectl drain $N --ignore-daemonsets --delete-emptydir-data --force
docker exec $N systemctl stop kubelet
docker exec $N cp /opt/v1.37.0/kubelet /opt/v1.37.0/kubectl /usr/bin/
docker exec $N systemctl daemon-reload
docker exec $N systemctl start kubelet
sleep 20
kubectl wait node $N --for=condition=Ready --timeout=120s
kubectl uncordon $N
kubectl config use-context kind-cka
```
The order is the point: kubeadm first, then the control plane, then drain, then the kubelet. In the real exam you get the versions with `apt-mark unhold`, `apt-get install kubeadm=1.37.x-*` and `apt-mark hold`, and you don't need `--ignore-preflight-errors`, which is here only because a kind node is a container. A worker node uses `kubeadm upgrade node` in place of `upgrade apply`.
