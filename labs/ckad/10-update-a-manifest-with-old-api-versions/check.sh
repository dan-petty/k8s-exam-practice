# shellcheck shell=bash
ok "disruption budget" is "$(kj -n legacy get pdb web -o jsonpath='{.spec.minAvailable}{.spec.selector.matchLabels.app}')" 1web
ok "autoscaler" is "$(kj -n legacy get hpa web -o jsonpath='{.spec.minReplicas}-{.spec.maxReplicas}-{.spec.metrics[0].resource.target.averageUtilization}')" 1-4-70
ok "no old versions in the file" sh -c "test -s '$LAB/new.yaml' && ! grep -qE 'v1beta1|v2beta' '$LAB/new.yaml'"
