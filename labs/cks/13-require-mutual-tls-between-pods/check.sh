# shellcheck shell=bash
ok "both workloads have the sidecar" retry 60 sh -c "kubectl --context kind-cks -n mesh get pods -o jsonpath='{range .items[*]}{.metadata.name} {.spec.initContainers[*].name} {.spec.containers[*].name}{\"\\n\"}{end}' | awk 'NF { n++; if (!/ istio-proxy/) bad = 1 } END { exit !(n >= 2 && !bad) }'"
ok "mode is STRICT" is "$(kj -n mesh get peerauthentication default -o jsonpath='{.spec.mtls.mode}')" STRICT
guard "caller gets in" retry 40 kubectl --context kind-cks -n mesh exec deploy/caller -c c -- wget -qO- -T 3 http://accounts
ok "outsider is refused" retry 40 kj -n legacy-apps exec outsider -- sh -c "! wget -qO- -T 3 http://accounts.mesh"
