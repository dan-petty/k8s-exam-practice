# Run a canary: one answer

```bash
kubectl -n shop scale deploy shop --replicas=4
kubectl apply -f - <<'Y'
apiVersion: apps/v1
kind: Deployment
metadata: {name: shop-canary, namespace: shop}
spec:
  replicas: 1
  selector: {matchLabels: {app: shop, track: canary}}
  template:
    metadata: {labels: {app: shop, track: canary}}
    spec:
      containers:
      - name: web
        image: nginx:1.28-alpine
        volumeMounts: [{name: p, mountPath: /usr/share/nginx/html}]
      volumes: [{name: p, configMap: {name: v2}}]
Y
kubectl -n shop patch svc shop --type=json -p '[{"op":"remove","path":"/spec/selector/track"}]'
kubectl -n shop rollout status deploy shop-canary --timeout=60s
```
The Service's selector has `track: stable` in it, so it would never reach the canary. Remove that key, and the split follows the number of Pods.
