# shellcheck shell=bash
ok "2 replicas are ready" retry 30 sh -c "[ \"\$(kubectl --context kind-ckad -n staging get deploy banner -o jsonpath='{.status.readyReplicas}/{.status.replicas}')\" = 2/2 ]"
ok "Pods have the new color" is "$(kj -n staging exec deploy/banner -- printenv COLOR)" blue
ok "ConfigMap is generated, with a hash" sh -c "kubectl --context kind-ckad -n staging get cm -o name | grep -qE 'banner-config-[a-z0-9]+'"
ok "label is on the Deployment, not in its selector" is "$(kj -n staging get deploy banner -o jsonpath='{.metadata.labels.env}/{.spec.selector.matchLabels.env}')" staging/
