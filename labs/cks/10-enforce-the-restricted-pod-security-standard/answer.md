# Enforce the restricted Pod security standard: one answer

```bash
kubectl label ns payments pod-security.kubernetes.io/enforce=restricted pod-security.kubernetes.io/enforce-version=latest
kubectl -n payments patch deploy gateway --type=json -p '[
  {"op":"replace","path":"/spec/template/spec/containers/0/securityContext","value":{
    "allowPrivilegeEscalation":false,
    "runAsNonRoot":true,
    "runAsUser":101,
    "capabilities":{"drop":["ALL"]},
    "seccompProfile":{"type":"RuntimeDefault"}}}]'
kubectl -n payments rollout status deploy gateway --timeout=180s
```
The label stops new Pods only, so the old ones keep running until you replace them. If a rollout hangs, `kubectl -n payments describe rs` lists each broken rule. The four settings to remember are `allowPrivilegeEscalation`, `runAsNonRoot`, `capabilities` and `seccompProfile`.
