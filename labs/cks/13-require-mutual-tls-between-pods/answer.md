# Require mutual TLS between Pods: one answer

```bash
kubectl label ns mesh istio-injection=enabled
kubectl -n mesh rollout restart deploy
kubectl apply -f - <<'Y'
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata: {name: default, namespace: mesh}
spec:
  mtls: {mode: STRICT}
Y
kubectl -n mesh rollout status deploy accounts --timeout=120s
kubectl -n mesh rollout status deploy caller --timeout=120s
```
Injection happens when a Pod is created, so restart the Deployments after you add the label. The default mode, `PERMISSIVE`, still takes plain traffic.
