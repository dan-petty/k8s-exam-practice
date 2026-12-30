# shellcheck shell=bash
C='{.spec.template.spec.containers[0]'
ok "startup" is "$(kj -n probes get deploy web -o jsonpath="$C.startupProbe.httpGet.path}$C.startupProbe.failureThreshold}/$C.startupProbe.periodSeconds}")" "/30/2"
ok "readiness" is "$(kj -n probes get deploy web -o jsonpath="$C.readinessProbe.httpGet.path}$C.readinessProbe.periodSeconds}/$C.readinessProbe.failureThreshold}")" "/5/2"
ok "liveness" is "$(kj -n probes get deploy web -o jsonpath="$C.livenessProbe.exec.command[0]}/$C.livenessProbe.periodSeconds}/$C.livenessProbe.initialDelaySeconds}")" "test/10/5"
guard "the Pod is ready and doesn't restart" sh -c "[ \"\$(kubectl --context kind-ckad -n probes get pods -l app=web --field-selector=status.phase=Running -o jsonpath='{.items[0].status.containerStatuses[0].ready}/{.items[0].status.containerStatuses[0].restartCount}')\" = true/0 ]"
