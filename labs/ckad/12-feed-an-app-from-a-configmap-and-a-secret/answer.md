# Feed an app from a ConfigMap and a Secret: one answer

```bash
kubectl -n config create cm ui --from-literal=THEME=dark --from-literal=PAGE_SIZE=25
kubectl -n config create secret generic api --from-literal=token=s3cr3t
kubectl apply -f - <<'Y'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: config}
spec:
  containers:
  - name: app
    image: busybox:1.37
    command: [sleep, 1d]
    envFrom: [{prefix: UI_, configMapRef: {name: ui}}]
    volumeMounts: [{name: api, mountPath: /etc/api, readOnly: true}]
  volumes: [{name: api, secret: {secretName: api, defaultMode: 0400}}]
Y
kubectl -n config patch cm ui -p '{"immutable":true}'
kubectl -n config wait pod app --for=condition=Ready --timeout=60s
```
In YAML, `0400` is octal. In JSON you would write 256. Variables are read once, when the container starts, and mounted files are updated later.
