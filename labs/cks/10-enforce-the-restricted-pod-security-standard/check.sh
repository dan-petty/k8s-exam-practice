# shellcheck shell=bash
ok "namespace enforces restricted" is "$(kj get ns payments -o jsonpath='{.metadata.labels.pod-security\.kubernetes\.io/enforce}')" restricted
guard "2 updated Pods run" retry 40 sh -c "[ \"\$(kubectl --context kind-cks -n payments get deploy gateway -o jsonpath='{.status.updatedReplicas}/{.status.readyReplicas}/{.status.replicas}')\" = 2/2/2 ]"
ok "not privileged" not sh -c "kubectl --context kind-cks -n payments get deploy gateway -o yaml | grep -q 'privileged: true'"
ok "a privileged Pod is refused" not kj -n payments run t --image=busybox:1.37 --privileged --dry-run=server
