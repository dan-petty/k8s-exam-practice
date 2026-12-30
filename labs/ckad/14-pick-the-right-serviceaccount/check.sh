# shellcheck shell=bash
ok "uses cm-reader" is "$(kj -n robots get deploy lister -o jsonpath='{.spec.template.spec.serviceAccountName}')" cm-reader
ok "the app gets its list" retry 40 sh -c "kubectl --context kind-ckad -n robots logs deploy/lister --tail=1 | grep -q ConfigMapList"
ok "user name saved" grep -q 'system:serviceaccount:robots:default' "$LAB/denied.txt"
