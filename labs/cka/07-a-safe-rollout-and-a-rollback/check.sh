# shellcheck shell=bash
ok "strategy" is "$(kj -n shop get deploy checkout -o jsonpath='{.spec.strategy.rollingUpdate.maxSurge}/{.spec.strategy.rollingUpdate.maxUnavailable}')" 1/0
ok "image is 1.29" is "$(kj -n shop get deploy checkout -o jsonpath='{.spec.template.spec.containers[0].image}')" nginx:1.29-alpine
ok "change cause" is "$(kj -n shop get deploy checkout -o jsonpath='{.metadata.annotations.kubernetes\.io/change-cause}')" "move to 1.29"
guard "4 ready" is "$(kj -n shop get deploy checkout -o jsonpath='{.status.readyReplicas}/{.status.updatedReplicas}')" 4/4
ok "answer file" is "$(tr -d '[:space:]' 2>/dev/null < "$LAB/available.txt")" 4
