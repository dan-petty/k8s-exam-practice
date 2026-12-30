# Move an Ingress to the Gateway API: one answer

```bash
kubectl -n legacy get ingress store -o yaml
kubectl apply -f - <<'Y'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata:
  name: edge
  namespace: legacy
spec:
  gatewayClassName: traefik
  listeners:
  - {name: web, protocol: HTTP, port: 80, hostname: store.lab.example}
---
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: store
  namespace: legacy
spec:
  parentRefs: [{name: edge}]
  hostnames: [store.lab.example]
  rules:
  - matches: [{path: {type: PathPrefix, value: /api/}}]
    filters:
    - type: RequestHeaderModifier
      requestHeaderModifier: {add: [{name: x-edge, value: gateway}]}
    backendRefs: [{name: store-api, port: 9090}]
  - matches: [{path: {type: PathPrefix, value: /}}]
    filters:
    - type: RequestHeaderModifier
      requestHeaderModifier: {add: [{name: x-edge, value: gateway}]}
    backendRefs: [{name: store, port: 8080}]
Y
sleep 5
kubectl -n legacy describe httproute store
kubectl -n legacy delete ingress store
```
Read the Ingress first, because the two Services use different ports. The `describe` output has the conditions `Accepted` and `ResolvedRefs`, and they tell you at once when a name or a port is wrong.
