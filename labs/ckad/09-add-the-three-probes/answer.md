# Add the three probes: one answer

```bash
kubectl -n probes patch deploy web -p '
spec:
  template:
    spec:
      containers:
      - name: nginx
        startupProbe: {httpGet: {path: /, port: 80}, failureThreshold: 30, periodSeconds: 2}
        readinessProbe: {httpGet: {path: /, port: 80}, periodSeconds: 5, failureThreshold: 2}
        livenessProbe: {exec: {command: [test, -f, /run/nginx.pid]}, periodSeconds: 10, initialDelaySeconds: 5}'
kubectl -n probes rollout status deploy web --timeout=60s
```
Readiness takes a Pod out of the Service, and liveness restarts the container. While the startup probe runs, the other two wait.
