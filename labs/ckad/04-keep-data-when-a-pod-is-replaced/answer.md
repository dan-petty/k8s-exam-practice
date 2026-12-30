# Keep data when a Pod is replaced: one answer

```bash
kubectl apply -f - <<'Y'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: pad-data, namespace: notes}
spec:
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 100Mi}}
Y
kubectl -n notes patch deploy pad -p '
spec:
  template:
    spec:
      containers:
      - name: nginx
        volumeMounts: [{name: data, mountPath: /data}]
      volumes: [{name: data, persistentVolumeClaim: {claimName: pad-data}}]'
kubectl -n notes rollout status deploy pad --timeout=60s
kubectl -n notes exec deploy/pad -- sh -c 'echo "keep me" > /data/note.txt'
kubectl -n notes delete pod -l app=pad
kubectl -n notes rollout status deploy pad --timeout=60s
kubectl -n notes exec deploy/pad -- cat /data/note.txt
```
The claim stays `Pending` until a Pod uses it. That's normal with `WaitForFirstConsumer`.
