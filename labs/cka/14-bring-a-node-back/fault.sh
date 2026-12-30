# shellcheck shell=bash
docker exec cka-worker3 sh -c 'sed -i "s#containerd/containerd.sock#containerd/containerd.socket#" /var/lib/kubelet/config.yaml && systemctl disable -q --now kubelet' 2>/dev/null
q k wait node/cka-worker3 --for=condition=Ready=Unknown --timeout=150s
q k uncordon cka-worker3
