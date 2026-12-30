# Bring a node back: one answer

```bash
kubectl describe node cka-worker3 | grep -A8 Conditions
docker exec cka-worker3 systemctl status kubelet --no-pager || true
docker exec cka-worker3 systemctl enable --now kubelet
sleep 5
docker exec cka-worker3 journalctl -u kubelet --no-pager -n 20
docker exec cka-worker3 grep containerRuntimeEndpoint /var/lib/kubelet/config.yaml
docker exec cka-worker3 ls /run/containerd
docker exec cka-worker3 sed -i 's#containerd.socket#containerd.sock#' /var/lib/kubelet/config.yaml
docker exec cka-worker3 systemctl restart kubelet
echo "kubelet could not reach the container runtime: wrong containerd socket path" > ~/exam-lab/cka/node.txt
kubectl wait node cka-worker3 --for=condition=Ready --timeout=90s
```
There are two faults. The kubelet was stopped and disabled, and once it starts, it fails on a wrong runtime socket in its config file. Always look again after the first fix. The usual path is `systemctl status kubelet`, then `journalctl -u kubelet`, then `/var/lib/kubelet/config.yaml`.
