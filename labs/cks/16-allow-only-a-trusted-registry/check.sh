# shellcheck shell=bash
ok "outside image is refused with the message" retry 20 sh -c "kubectl --context kind-cks -n build run t --image=nginx:1.28-alpine --dry-run=server 2>&1 | grep -q 'image must come from registry.lab.example'"
guard "trusted image is accepted" kj -n build run t --image=registry.lab.example/app:1 --dry-run=server
ok "init containers count too" not sh -c "printf '%s' '{\"apiVersion\":\"v1\",\"kind\":\"Pod\",\"metadata\":{\"name\":\"t\",\"namespace\":\"build\"},\"spec\":{\"initContainers\":[{\"name\":\"i\",\"image\":\"busybox:1.37\"}],\"containers\":[{\"name\":\"c\",\"image\":\"registry.lab.example/app:1\"}]}}' | kubectl --context kind-cks apply --dry-run=server -f -"
guard "other namespaces aren't affected" kj -n apps run t --image=nginx:1.28-alpine --dry-run=server
