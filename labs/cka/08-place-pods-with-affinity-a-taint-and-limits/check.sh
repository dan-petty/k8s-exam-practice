# shellcheck shell=bash
ok "both Pods on cka-worker" is "$(kj -n data get pod -l app=indexer --field-selector=status.phase=Running -o jsonpath='{range .items[*]}{.spec.nodeName} {end}')" "cka-worker cka-worker "
ok "uses required node affinity" sh -c "kubectl --context kind-cka -n data get deploy indexer -o yaml | grep -q requiredDuringSchedulingIgnoredDuringExecution"
ok "taint is NoSchedule only" is "$(kj get node cka-worker -o jsonpath='{.spec.taints[*].effect}')" NoSchedule
ok "limits" is "$(kj -n data get deploy indexer -o jsonpath='{.spec.template.spec.containers[0].resources.requests.cpu}{.spec.template.spec.containers[0].resources.limits.memory}')" 50m64Mi
