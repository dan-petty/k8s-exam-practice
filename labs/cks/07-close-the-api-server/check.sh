# shellcheck shell=bash
P="$(kj -n kube-system get pod kube-apiserver-cks-control-plane -o yaml)"
guard "API server answers" retry 60 kubectl --context kind-cks get --raw /readyz
ok "Node and RBAC" sh -c "printf '%s' \"\$0\" | grep -q -- '--authorization-mode=Node,RBAC'" "$P"
ok "NodeRestriction" sh -c "printf '%s' \"\$0\" | grep -q -- '--enable-admission-plugins=.*NodeRestriction'" "$P"
ok "anonymous users can't list Pods" no_can system:anonymous list pods
