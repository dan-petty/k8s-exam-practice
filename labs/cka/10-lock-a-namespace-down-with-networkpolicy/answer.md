# Lock a namespace down with NetworkPolicy: one answer

```bash
kubectl apply -f - <<'Y'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: default-deny, namespace: finance}
spec:
  podSelector: {}
  policyTypes: [Ingress]
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: ledger-from-frontend, namespace: finance}
spec:
  podSelector: {matchLabels: {app: ledger}}
  policyTypes: [Ingress]
  ingress:
  - from:
    - namespaceSelector: {matchLabels: {team: frontend}}
      podSelector: {matchLabels: {role: web}}
    ports:
    - {protocol: TCP, port: 80}
Y
```
Look at the dashes. `namespaceSelector` and `podSelector` in one list item means both must match. With a dash before each, either one is enough, and that lets in too much.
