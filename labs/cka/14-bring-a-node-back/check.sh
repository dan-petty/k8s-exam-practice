# shellcheck shell=bash
ok "node is Ready (allow a minute)" retry 60 sh -c "[ \"\$(kubectl --context kind-cka get node cka-worker3 -o jsonpath='{.status.conditions[?(@.type==\"Ready\")].status}')\" = True ]"
ok "kubelet starts at boot" is "$(docker exec cka-worker3 systemctl is-enabled kubelet)" enabled
ok "reason saved" grep -qiE 'containerd|socket|sock|runtime|cri' "$LAB/node.txt"
