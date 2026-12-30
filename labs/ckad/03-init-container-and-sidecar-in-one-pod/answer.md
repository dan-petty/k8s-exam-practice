# Init container and sidecar in one Pod: one answer

```bash
kubectl apply -f - <<'Y'
apiVersion: v1
kind: Pod
metadata: {name: player, namespace: media}
spec:
  volumes: [{name: site, emptyDir: {}}]
  initContainers:
  - name: fetch
    image: busybox:1.37
    command: [sh, -c, "echo 'now playing' > /site/index.html"]
    volumeMounts: [{name: site, mountPath: /site}]
  - name: ticker
    image: busybox:1.37
    restartPolicy: Always
    command: [sh, -c, "while true; do date >> /site/log.txt; sleep 5; done"]
    volumeMounts: [{name: site, mountPath: /site}]
  containers:
  - name: web
    image: nginx:1.28-alpine
    volumeMounts: [{name: site, mountPath: /usr/share/nginx/html, readOnly: true}]
Y
kubectl -n media wait pod player --for=condition=Ready --timeout=60s
```
Init containers run in order, so put `fetch` before `ticker`. `restartPolicy: Always` on an init container is what makes it a sidecar.
