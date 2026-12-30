# Open a path through NetworkPolicies: one answer

```bash
kubectl -n chat get pods --show-labels
kubectl -n chat describe netpol
kubectl -n chat label pod api tier=backend --overwrite
kubectl -n chat label pod web tier=frontend --overwrite
```
Read each policy as a sentence: "Pods labelled X accept traffic from Pods labelled Y." The Service `api` selects the same label, so the one change fixes both.
