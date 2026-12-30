# Place Pods with affinity, a taint and limits: one answer

```bash
kubectl taint node cka-worker dedicated=batch:PreferNoSchedule-
kubectl taint node cka-worker dedicated=batch:NoSchedule
kubectl apply -f - <<'Y'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: indexer
  namespace: data
spec:
  replicas: 2
  selector: {matchLabels: {app: indexer}}
  template:
    metadata: {labels: {app: indexer}}
    spec:
      affinity:
        nodeAffinity:
          requiredDuringSchedulingIgnoredDuringExecution:
            nodeSelectorTerms:
            - matchExpressions:
              - {key: disk, operator: In, values: [ssd]}
      tolerations:
      - {key: dedicated, operator: Equal, value: batch, effect: NoSchedule}
      containers:
      - name: web
        image: nginx:1.28-alpine
        resources:
          requests: {cpu: 50m, memory: 32Mi}
          limits: {memory: 64Mi}
Y
kubectl -n data rollout status deploy indexer
```
A toleration only allows a Pod onto a node. The affinity is what sends it there, so you need both.
