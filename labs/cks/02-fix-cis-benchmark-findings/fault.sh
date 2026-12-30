# shellcheck shell=bash
docker exec "$WN" sh -c 'sed -i "/^  anonymous:/{n;s/false/true/}; s/^  mode: Webhook/  mode: AlwaysAllow/" /var/lib/kubelet/config.yaml && systemctl restart kubelet'
