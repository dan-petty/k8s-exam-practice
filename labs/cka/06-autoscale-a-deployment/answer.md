# Autoscale a Deployment: one answer

```bash
kubectl -n web set resources deploy api --requests=cpu=100m,memory=64Mi
kubectl apply -f - <<'Y'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: api
  namespace: web
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: api}
  minReplicas: 2
  maxReplicas: 6
  metrics:
  - type: Resource
    resource:
      name: cpu
      target: {type: Utilization, averageUtilization: 60}
  behavior:
    scaleDown:
      stabilizationWindowSeconds: 120
Y
```
Without a CPU request there is nothing to take 60% of, and the target shows `<unknown>`. `kubectl autoscale` makes the object quickly, and then you add `behavior` with `kubectl edit`.
