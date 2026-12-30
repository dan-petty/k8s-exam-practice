# shellcheck shell=bash
ok "both workloads have the sidecar" retry 60 sh -c "[ \"\$(kubectl --context kind-cks -n mesh get pods -o yaml | grep -c 'name: istio-proxy\$')\" -ge 2 ]"
ok "mode is STRICT" is "$(kj -n mesh get peerauthentication default -o jsonpath='{.spec.mtls.mode}')" STRICT
guard "caller gets in" retry 40 kubectl --context kind-cks -n mesh exec deploy/caller -c c -- wget -qO- -T 3 http://accounts
ok "outsider is refused" kj -n legacy-apps exec outsider -- sh -c "! wget -qO- -T 3 http://accounts.mesh"
