# Logs and resource use: one answer

```bash
kubectl -n logs patch deploy billing -p '
spec:
  template:
    spec:
      volumes:
      - {name: applog, emptyDir: {}}
      containers:
      - name: app
        volumeMounts: [{name: applog, mountPath: /var/log/app}]
      initContainers:
      - name: log-tail
        image: busybox:1.37
        restartPolicy: Always
        command: [sh, -c, "tail -n +1 -F /var/log/app/billing.log"]
        volumeMounts: [{name: applog, mountPath: /var/log/app}]'
kubectl -n logs rollout status deploy billing
sleep 45
kubectl -n logs logs deploy/billing -c log-tail | grep ERROR | head -5 > ~/exam-lab/cka/errors.txt
kubectl -n busy top pod --sort-by=cpu
kubectl -n busy top pod --sort-by=cpu --no-headers | head -1 | awk '{print $1}' > ~/exam-lab/cka/busiest.txt
```
A native sidecar is an init container with `restartPolicy: Always`. It starts before the app and doesn't stop the Pod from finishing. Both containers need the shared `emptyDir`. `tail -F` waits until the file exists, and `tail -f` gives up.
