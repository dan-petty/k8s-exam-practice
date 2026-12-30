# shellcheck shell=bash
ok "root filesystem is read-only" is "$(kj -n runtime get deploy cachebox -o jsonpath='{.spec.template.spec.containers[0].securityContext.readOnlyRootFilesystem}/{.spec.template.spec.containers[0].securityContext.allowPrivilegeEscalation}')" true/false
guard "it runs" retry 40 sh -c "[ \"\$(kubectl --context kind-cks -n runtime get deploy cachebox -o jsonpath='{.status.updatedReplicas}/{.status.readyReplicas}/{.status.replicas}')\" = 1/1/1 ]"
ok "the web folder can't be changed" sh -c "kubectl --context kind-cks -n runtime exec deploy/cachebox -- touch /usr/share/nginx/html/x 2>&1 | grep -qi 'read-only'"
guard "only emptyDir volumes" not sh -c "kubectl --context kind-cks -n runtime get deploy cachebox -o yaml | grep -qE 'hostPath|persistentVolumeClaim'"
