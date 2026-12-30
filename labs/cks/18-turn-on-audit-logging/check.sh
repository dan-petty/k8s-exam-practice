# shellcheck shell=bash
guard "API server answers" retry 60 kubectl --context kind-cks get --raw /readyz
kj -n vault get secret db -o name >/dev/null
kj -n payments annotate deploy gateway audit-check="$(date +%s)" --overwrite >/dev/null
kj -n apps get pods >/dev/null; sleep 3
A="docker exec cks-control-plane cat /var/log/kubernetes/audit/audit.log"
ok "Secret reads are logged, without content" sh -c "$A | grep '\"resource\":\"secrets\"' | grep -q '\"level\":\"Metadata\"' && ! $A | grep '\"resource\":\"secrets\"' | grep -q responseObject"
ok "Deployment changes in payments are logged in full" sh -c "$A | grep '\"resource\":\"deployments\"' | grep '\"namespace\":\"payments\"' | grep -q responseObject"
ok "nothing else is logged" sh -c "$A | grep -q . && ! $A | grep -q '\"resource\":\"pods\"'"
Q="$(kj -n kube-system get pod kube-apiserver-cks-control-plane -o yaml)"
ok "rotation settings" sh -c "for f in maxage=7 maxbackup=2 maxsize=50; do printf '%s' \"\$0\" | grep -q -- \"--audit-log-\$f\" || exit 1; done" "$Q"
