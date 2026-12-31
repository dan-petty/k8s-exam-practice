# shellcheck shell=bash
# Helm 3 needs -a to list each release. Helm 4 has no -a, because it lists each release by default.
ok "only dashboard is left" is "$({ helm --kube-context kind-ckad -n tools list -aq || helm --kube-context kind-ckad -n tools list -q; } 2>/dev/null | tr '\n' ' ')" "dashboard "
ok "2 replicas of 1.29 run" retry 30 sh -c "[ \"\$(kubectl --context kind-ckad -n tools get deploy dashboard -o jsonpath='{.status.readyReplicas} {.spec.template.spec.containers[0].image}')\" = '2 nginx:1.29-alpine' ]"
ok "values saved" sh -c "grep -q 'replicas: 2' '$LAB/values.yaml' && grep -q '1.29-alpine' '$LAB/values.yaml'"
