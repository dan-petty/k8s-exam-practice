# shellcheck shell=bash
ok "sidecar is an init container that keeps running" is "$(kj -n logs get deploy billing -o jsonpath='{.spec.template.spec.initContainers[?(@.name=="log-tail")].restartPolicy}')" Always
ok "sidecar streams the log" sh -c "kubectl --context kind-cka -n logs logs deploy/billing -c log-tail | grep -q invoice"
ok "5 error lines" sh -c "[ \$(grep -c '^ERROR' '$LAB/errors.txt') = 5 ] && [ \$(grep -c . '$LAB/errors.txt') = 5 ]"
ok "busiest Pod" is "$(tr -d '[:space:]' 2>/dev/null < "$LAB/busiest.txt")" worker-2
