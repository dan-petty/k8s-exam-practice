# shellcheck shell=bash
ok "listener" is "$(kj -n legacy get gateway edge -o jsonpath='{.spec.gatewayClassName} {.spec.listeners[0].name} {.spec.listeners[0].port} {.spec.listeners[0].hostname}')" "traefik web 80 store.lab.example"
ok "route is accepted" is "$(kj -n legacy get httproute store -o jsonpath='{.status.parents[0].conditions[?(@.type=="Accepted")].status}')" True
guard "/ reaches the storefront" is "$(docker exec cka-worker curl -s -m 5 -H 'Host: store.lab.example' localhost:30080/)" storefront
guard "/api/ reaches the API" is "$(docker exec cka-worker curl -s -m 5 -H 'Host: store.lab.example' localhost:30080/api/)" orders-api
ok "header filter" sh -c "kubectl --context kind-cka -n legacy get httproute store -o yaml | grep -qi x-edge"
ok "Ingress is gone" is "$(kj -n legacy get ingress -o name)" ""
