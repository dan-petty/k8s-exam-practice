# shellcheck shell=bash
ok "handler" is "$(kj get runtimeclass sandboxed -o jsonpath='{.handler}')" test-handler
ok "Deployment runs with it" retry 40 sh -c "[ \"\$(kubectl --context kind-cks -n sandbox get pods -l app=untrusted --field-selector=status.phase=Running -o jsonpath='{.items[*].spec.runtimeClassName}')\" = sandboxed ]"
