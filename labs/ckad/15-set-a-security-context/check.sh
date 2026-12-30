# shellcheck shell=bash
# shellcheck disable=SC2016 # The shell in the container expands it.
ok "user and group" is "$(kj -n secure exec edge -- sh -c 'echo $(id -u):$(id -g)')" 1000:3000
ok "volume belongs to group 2000" is "$(kj -n secure exec edge -- stat -c %g /work)" 2000
ok "capabilities" is "$(kj -n secure get pod edge -o jsonpath='{.spec.containers[0].securityContext.capabilities.drop[*]}/{.spec.containers[0].securityContext.capabilities.add[*]}')" ALL/NET_BIND_SERVICE
ok "no privilege escalation" is "$(kj -n secure get pod edge -o jsonpath='{.spec.containers[0].securityContext.allowPrivilegeEscalation}')" false
