# shellcheck shell=bash
ok "locked uses the profile" is "$(kj -n runtime get pod locked -o jsonpath='{.spec.securityContext.seccompProfile.localhostProfile}{.spec.containers[0].securityContext.seccompProfile.localhostProfile}')" profiles/no-chmod.json
ok "chmod fails in locked" sh -c "kubectl --context kind-cks -n runtime exec locked -- chmod 777 /tmp 2>&1 | grep -q 'not permitted'"
ok "plain uses RuntimeDefault" is "$(kj -n runtime get pod plain -o jsonpath='{.spec.securityContext.seccompProfile.type}{.spec.containers[0].securityContext.seccompProfile.type}')" RuntimeDefault
ok "error saved" grep -q 'not permitted' "$LAB/seccomp.txt"
