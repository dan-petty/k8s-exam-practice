# shellcheck shell=bash
ok "API server answers (allow a minute)" retry 60 kubectl --context kind-cka-fix get --raw /readyz
ok "scheduler is Ready" retry 60 sh -c "[ \"\$(kubectl --context kind-cka-fix -n kube-system get pod kube-scheduler-cka-fix-control-plane -o jsonpath='{.status.containerStatuses[0].ready}')\" = true ]"
ok "2 probe Pods are ready" retry 60 sh -c "[ \"\$(kubectl --context kind-cka-fix get deploy probe -o jsonpath='{.status.readyReplicas}')\" = 2 ]"
