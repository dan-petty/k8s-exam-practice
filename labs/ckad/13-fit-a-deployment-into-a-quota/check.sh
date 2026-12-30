# shellcheck shell=bash
ok "4 Pods are ready" retry 40 sh -c "[ \"\$(kubectl --context kind-ckad -n limits get deploy batch -o jsonpath='{.status.readyReplicas}')\" = 4 ]"
ok "requests and limit" is "$(kj -n limits get deploy batch -o jsonpath='{.spec.template.spec.containers[0].resources.requests.cpu} {.spec.template.spec.containers[0].resources.requests.memory} {.spec.template.spec.containers[0].resources.limits.memory}')" "100m 128Mi 256Mi"
guard "quota is unchanged" is "$(kj -n limits get quota team -o jsonpath='{.spec.hard.requests\.memory}{.spec.hard.requests\.cpu}')" 512Mi500m
