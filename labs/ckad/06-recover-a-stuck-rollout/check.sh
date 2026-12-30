# shellcheck shell=bash
ok "image is 1.29" is "$(kj -n release get deploy portal -o jsonpath='{.spec.template.spec.containers[0].image}')" nginx:1.29-alpine
ok "4 replicas are ready" retry 30 sh -c "[ \"\$(kubectl --context kind-ckad -n release get deploy portal -o jsonpath='{.status.readyReplicas}/{.status.replicas}')\" = 4/4 ]"
ok "revision saved" is "$(tr -d '[:space:]' 2>/dev/null < "$LAB/revision.txt")" "$(kj -n release get deploy portal -o jsonpath='{.metadata.annotations.deployment\.kubernetes\.io/revision}')"
