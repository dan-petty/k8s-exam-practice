# shellcheck shell=bash
ok "answers on the node port" sh -c "docker exec cka-worker curl -s -m 5 localhost:30085 | grep -qi nginx"
ok "targets the port by name" is "$(kj -n web get svc portal -o jsonpath='{.spec.ports[0].port}>{.spec.ports[0].targetPort}')" "8080>http"
ok "2 addresses saved" sh -c "for ip in \$(kubectl --context kind-cka -n web get endpointslice -l kubernetes.io/service-name=portal -o jsonpath='{.items[*].endpoints[*].addresses[0]}'); do grep -q \$ip '$LAB/endpoints.txt' || exit 1; done; [ \$(grep -c . '$LAB/endpoints.txt') = 2 ]"
