# shellcheck shell=bash
L=ledger.finance.svc.cluster.local
guard "the web Pod in frontend gets in" retry 15 sh -c "kubectl --context kind-cka -n frontend exec allowed -- wget -qO- -T 3 $L"
guard "another Pod in frontend is blocked" not kj -n frontend exec other -- wget -qO- -T 3 $L
guard "a web Pod in another namespace is blocked" not kj -n ci exec stranger -- wget -qO- -T 3 $L
ok "default-deny covers all Pods" is "$(kj -n finance get netpol default-deny -o jsonpath='{.spec.podSelector}{.spec.policyTypes}')" '{}["Ingress"]'
