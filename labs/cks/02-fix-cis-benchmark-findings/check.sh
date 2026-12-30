# shellcheck shell=bash
ok "kubelet turns anonymous requests away" retry 40 sh -c "[ \"\$(docker exec cks-worker curl -sk -o /dev/null -w '%{http_code}' https://localhost:10250/pods)\" = 401 ]"
ok "kubelet authorization is Webhook" sh -c "docker exec cks-worker grep -A1 '^authorization' /var/lib/kubelet/config.yaml | grep -q 'mode: Webhook'"
ok "controller manager profiling is off" retry 60 sh -c "kubectl --context kind-cks -n kube-system get pod kube-controller-manager-cks-control-plane -o yaml | grep -q -- --profiling=false"
ok "scheduler profiling is off" retry 60 sh -c "kubectl --context kind-cks -n kube-system get pod kube-scheduler-cks-control-plane -o yaml | grep -q -- --profiling=false"
guard "worker is Ready" retry 60 sh -c "[ \"\$(kubectl --context kind-cks get node cks-worker -o jsonpath='{.status.conditions[?(@.type==\"Ready\")].status}')\" = True ]"
