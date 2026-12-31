# Apply a seccomp profile: one answer

```bash
kubectl apply -f - <<'Y'
apiVersion: v1
kind: Pod
metadata: {name: locked, namespace: runtime}
spec:
  securityContext:
    seccompProfile: {type: Localhost, localhostProfile: profiles/no-chmod.json}
  containers: [{name: c, image: "busybox:1.37", command: [sleep, 1d]}]
---
apiVersion: v1
kind: Pod
metadata: {name: plain, namespace: runtime}
spec:
  securityContext:
    seccompProfile: {type: RuntimeDefault}
  containers: [{name: c, image: "busybox:1.37", command: [sleep, 1d]}]
Y
kubectl -n runtime wait pod locked plain --for=condition=Ready --timeout=180s
kubectl -n runtime exec locked -- chmod 777 /tmp 2> ~/exam-lab/cks/seccomp.txt || true
```
The path is relative to `/var/lib/kubelet/seccomp`. A wrong path leaves the Pod in `CreateContainerError`.
