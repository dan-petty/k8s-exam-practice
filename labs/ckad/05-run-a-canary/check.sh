# shellcheck shell=bash
ok "4 stable Pods and 1 canary" is "$(kj -n shop get deploy shop shop-canary -o jsonpath='{range .items[*]}{.status.readyReplicas} {end}')" "4 1 "
guard "Service sends to 5 Pods" is "$(kj -n shop get endpointslice -l kubernetes.io/service-name=shop -o jsonpath='{.items[*].endpoints[*].addresses[0]}' | wc -w | tr -d ' ')" 5
ok "both versions answer" sh -c "o=\$(kubectl --context kind-ckad -n shop exec client -- sh -c 'for i in \$(seq 60); do wget -qO- shop; done'); echo \"\$o\" | grep -q v1 && echo \"\$o\" | grep -q v2"
