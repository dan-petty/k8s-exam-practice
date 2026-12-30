# Set a security context: one answer

```bash
kubectl -n secure delete pod edge --now
kubectl apply -f - <<'Y'
apiVersion: v1
kind: Pod
metadata: {name: edge, namespace: secure}
spec:
  securityContext: {runAsUser: 1000, runAsGroup: 3000, fsGroup: 2000}
  containers:
  - name: edge
    image: busybox:1.37
    command: [sleep, 1d]
    securityContext:
      allowPrivilegeEscalation: false
      capabilities: {drop: [ALL], add: [NET_BIND_SERVICE]}
    volumeMounts: [{name: work, mountPath: /work}]
  volumes: [{name: work, emptyDir: {}}]
Y
kubectl -n secure wait pod edge --for=condition=Ready --timeout=60s
```
`fsGroup` belongs to the Pod. Capabilities and `allowPrivilegeEscalation` belong to the container. Most of these fields can't be changed on a running Pod, so you recreate it.
