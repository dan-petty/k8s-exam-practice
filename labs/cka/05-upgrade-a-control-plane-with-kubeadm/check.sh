# shellcheck shell=bash
ok "kubelet is v1.37.0" is "$(kubectl --context kind-cka-up get node cka-up-control-plane -o jsonpath='{.status.nodeInfo.kubeletVersion}')" v1.37.0
ok "API server is v1.37.0" sh -c "kubectl --context kind-cka-up -n kube-system get pod kube-apiserver-cka-up-control-plane -o jsonpath='{.spec.containers[0].image}' | grep -q v1.37.0"
guard "node is schedulable" is "$(kubectl --context kind-cka-up get node cka-up-control-plane -o jsonpath='{.spec.unschedulable}')" ""
guard "node is Ready" is "$(kubectl --context kind-cka-up get node cka-up-control-plane -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}')" True
