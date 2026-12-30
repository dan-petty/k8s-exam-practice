# shellcheck shell=bash
ok "metadata is blocked" retry 15 sh -c "kubectl --context kind-cks -n apps get netpol no-metadata && ! kubectl --context kind-cks -n apps exec tool -- wget -qO- -T 3 http://169.254.169.254"
guard "DNS and other traffic still work" sh -c "kubectl --context kind-cks -n apps exec tool -- wget -qO- -T 5 http://web.apps.svc.cluster.local"
ok "covers all Pods, egress only" is "$(kj -n apps get netpol no-metadata -o jsonpath='{.spec.podSelector}{.spec.policyTypes}')" '{}["Egress"]'
