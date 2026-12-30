# shellcheck shell=bash
ok "min and max" is "$(kj -n web get hpa api -o jsonpath='{.spec.minReplicas}-{.spec.maxReplicas}')" 2-6
ok "CPU target 60" is "$(kj -n web get hpa api -o jsonpath='{.spec.metrics[0].resource.name}{.spec.metrics[0].resource.target.averageUtilization}')" cpu60
ok "scale-down window" is "$(kj -n web get hpa api -o jsonpath='{.spec.behavior.scaleDown.stabilizationWindowSeconds}')" 120
ok "requests set" is "$(kj -n web get deploy api -o jsonpath='{.spec.template.spec.containers[0].resources.requests.cpu}')" 100m
ok "at least 2 replicas run (allow a minute)" retry 90 sh -c "[ \"\$(kubectl --context kind-cka -n web get deploy api -o jsonpath='{.status.readyReplicas}')\" -ge 2 ]"
