# shellcheck shell=bash
ok "release is at revision 3" sh -c 'helm --kube-context kind-cka -n helm-lab history intranet -o json | grep -q "\"revision\":3"'
ok "3 replicas" is "$(kj -n helm-lab get deploy intranet-portal -o jsonpath='{.spec.replicas}')" 3
ok "image is back to 1.28" is "$(kj -n helm-lab get deploy intranet-portal -o jsonpath='{.spec.template.spec.containers[0].image}')" nginx:1.28-alpine
ok "history file" grep -qi rollback "$LAB/helm-history.txt"
