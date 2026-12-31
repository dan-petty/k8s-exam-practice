# Require mutual TLS between Pods: one answer

```bash
kubectl label ns mesh istio-injection=enabled
until kubectl -n mesh run probe --image=nginx --dry-run=server -o yaml | grep -q istio-proxy; do sleep 1; done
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
Injection happens when a Pod is created, so restart the Deployments after you add the label. The API server can need a moment to see the new label, and a Pod that starts before that gets no sidecar. The dry run creates nothing and shows when injection works. You can also look at `kubectl -n mesh get pods`: each Pod with a sidecar shows `2/2`. The default mode, `PERMISSIVE`, still takes plain traffic.
