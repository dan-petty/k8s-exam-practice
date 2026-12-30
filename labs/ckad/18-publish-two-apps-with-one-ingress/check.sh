# shellcheck shell=bash
ok "/cart reaches cart" retry 15 sh -c "docker exec ckad-control-plane curl -s -m 3 -H 'Host: store.lab.example' localhost:30080/cart | grep -q '^cart'"
ok "/anything reaches catalog" sh -c "docker exec ckad-control-plane curl -s -m 3 -H 'Host: store.lab.example' localhost:30080/anything | grep -q '^catalog'"
ok "Services are ClusterIP on port 80" is "$(kj -n store get svc cart catalog -o jsonpath='{range .items[*]}{.spec.type}{.spec.ports[0].port} {end}')" "ClusterIP80 ClusterIP80 "
ok "the rule names the host" sh -c "kubectl --context kind-ckad -n store get ingress store -o jsonpath='{.spec.rules[*].host}' | grep -qx store.lab.example"
