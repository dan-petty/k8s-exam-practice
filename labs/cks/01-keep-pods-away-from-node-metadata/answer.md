# Keep Pods away from node metadata: one answer

```bash
kubectl apply -f - <<'Y'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: no-metadata, namespace: apps}
spec:
  podSelector: {}
  policyTypes: [Egress]
  egress:
  - to:
    - ipBlock:
        cidr: 0.0.0.0/0
        except: [169.254.169.254/32]
Y
```
NetworkPolicy has no deny rule, so you allow everything except the one address. List `policyTypes: [Egress]` only, or you would cut off incoming traffic too.
