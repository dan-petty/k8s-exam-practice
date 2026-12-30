# shellcheck shell=bash
ok "suspect" is "$(tr -d '[:space:]' 2>/dev/null < "$LAB/suspect.txt")" thumbs
ok "quarantine covers only its Pods, both ways" sh -c "[ \"\$(kubectl --context kind-cks -n intake get netpol quarantine -o jsonpath='{.spec.podSelector.matchLabels.app} {.spec.policyTypes[*]}{.spec.ingress}{.spec.egress}' | tr ' ' '\n' | sort | tr '\n' ' ')\" = 'Egress Ingress thumbs ' ]"
guard "the Pods still run" is "$(kj -n intake get deploy thumbs -o jsonpath='{.status.readyReplicas}')" 1
ok "Falco accepts the rule" sh -c "docker run --rm -v '$LAB:/w' falcosecurity/falco:latest falco -V /w/falco-rule.yaml"
ok "rule has the name, priority and file" sh -c "grep -q 'Shadow file read in container' '$LAB/falco-rule.yaml' && grep -qi 'priority: *WARNING' '$LAB/falco-rule.yaml' && grep -q '/etc/shadow' '$LAB/falco-rule.yaml'"
