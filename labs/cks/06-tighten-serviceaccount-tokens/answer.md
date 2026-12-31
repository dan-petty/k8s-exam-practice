# Tighten ServiceAccount tokens: one answer

```bash
kubectl -n vault patch sa default -p '{"automountServiceAccountToken":false}'
kubectl -n vault delete pod client --now
kubectl apply -f - <<'Y'
apiVersion: v1
kind: ServiceAccount
metadata: {name: fetcher, namespace: vault}
automountServiceAccountToken: false
---
apiVersion: v1
kind: Pod
metadata: {name: client, namespace: vault}
spec:
  serviceAccountName: fetcher
  containers:
  - name: client
    image: busybox:1.37
    command: [sleep, 1d]
    volumeMounts: [{name: token, mountPath: /var/run/secrets/vault, readOnly: true}]
  volumes:
  - name: token
    projected:
      sources:
      - serviceAccountToken: {path: token, audience: vault, expirationSeconds: 600}
Y
kubectl -n vault wait pod client --for=condition=Ready --timeout=180s
```
600 seconds is the shortest lifetime allowed. The kubelet replaces the token before it runs out.
