# Fix CIS benchmark findings: one answer

```bash
docker exec cks-worker grep -A12 '^authentication' /var/lib/kubelet/config.yaml
docker exec cks-worker sed -i '/^  anonymous:/{n;s/true/false/}; s/^  mode: AlwaysAllow/  mode: Webhook/' /var/lib/kubelet/config.yaml
docker exec cks-worker systemctl restart kubelet
docker exec cks-control-plane sed -i '/- kube-controller-manager$/a\    - --profiling=false' /etc/kubernetes/manifests/kube-controller-manager.yaml
docker exec cks-control-plane sed -i '/- kube-scheduler$/a\    - --profiling=false' /etc/kubernetes/manifests/kube-scheduler.yaml
sleep 20
kubectl -n kube-system get pods
```
The kubelet reads a config file, so it needs a restart. The control plane parts are static Pods, so saving the file is enough. `401` from port 10250 shows that anonymous requests are refused.
