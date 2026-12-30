# shellcheck shell=bash
ok "client gets the page" retry 30 sh -c "kubectl --context kind-ckad -n front exec client -- wget -qO- -T 3 http://site | grep -qi nginx"
ok "both Pods are ready" retry 30 sh -c "[ \"\$(kubectl --context kind-ckad -n front get deploy site -o jsonpath='{.status.readyReplicas}/{.status.replicas}')\" = 2/2 ]"
ok "a readiness probe is still there" sh -c "kubectl --context kind-ckad -n front get deploy site -o yaml | grep -q readinessProbe && [ \"\$(kubectl --context kind-ckad -n front get deploy site -o jsonpath='{.spec.template.spec.containers[0].readinessProbe.httpGet.path}')\" != /healthz ]"
