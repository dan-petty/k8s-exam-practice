# Update a manifest with old API versions: one answer

```bash
kubectl apply -f ~/exam-lab/ckad/old.yaml || true
kubectl api-resources | grep -E 'poddisruptionbudgets|horizontalpodautoscalers'
kubectl explain hpa.spec.metrics.resource.target
cat > ~/exam-lab/ckad/new.yaml <<'Y'
apiVersion: policy/v1
kind: PodDisruptionBudget
metadata: {name: web, namespace: legacy}
spec:
  minAvailable: 1
  selector: {matchLabels: {app: web}}
---
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: web, namespace: legacy}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: web}
  minReplicas: 1
  maxReplicas: 4
  metrics:
  - type: Resource
    resource: {name: cpu, target: {type: Utilization, averageUtilization: 70}}
Y
kubectl apply -f ~/exam-lab/ckad/new.yaml
```
A new version can move fields as well. Here `targetAverageUtilization` became `target.averageUtilization`.
