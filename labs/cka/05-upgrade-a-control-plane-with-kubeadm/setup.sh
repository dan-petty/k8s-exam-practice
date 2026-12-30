# shellcheck shell=bash
docker exec cka-up-control-plane mkdir -p /opt/v1.37.0
for b in kubeadm kubelet kubectl; do docker cp -q "cka-control-plane:/usr/bin/$b" "$LAB/.$b" && docker cp -q "$LAB/.$b" "cka-up-control-plane:/opt/v1.37.0/$b" && rm -f "$LAB/.$b"; done
docker exec cka-control-plane sh -c 'ctr -n k8s.io images export - $(ctr -n k8s.io images ls -q | grep -E "^registry.k8s.io/(kube-|etcd|coredns|pause)" | grep -v sha256)' 2>/dev/null | docker exec -i cka-up-control-plane ctr -n k8s.io images import - >/dev/null 2>&1
docker exec cka-up-control-plane ctr -n k8s.io images tag registry.k8s.io/pause:3.10 registry.k8s.io/pause:3.10.2 >/dev/null 2>&1
