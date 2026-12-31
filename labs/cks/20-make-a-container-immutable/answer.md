# Make a container immutable: one answer

```bash
kubectl -n runtime patch deploy cachebox -p '
spec:
  template:
    spec:
      containers:
      - name: nginx
        securityContext: {readOnlyRootFilesystem: true, allowPrivilegeEscalation: false}
        volumeMounts:
        - {name: cache, mountPath: /var/cache/nginx}
        - {name: run, mountPath: /run}
      volumes:
      - {name: cache, emptyDir: {}}
      - {name: run, emptyDir: {}}'
kubectl -n runtime rollout status deploy cachebox --timeout=180s
```
Set the flag first and read the crash log: nginx names each folder that it can't write to, and you add an `emptyDir` for each.
