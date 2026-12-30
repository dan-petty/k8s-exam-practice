# Make a StorageClass and reuse a released volume: one answer

```bash
kubectl patch sc standard -p '{"metadata":{"annotations":{"storageclass.kubernetes.io/is-default-class":"false"}}}'
kubectl apply -f - <<'Y'
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata:
  name: fast-keep
  annotations: {storageclass.kubernetes.io/is-default-class: "true"}
provisioner: rancher.io/local-path
reclaimPolicy: Retain
volumeBindingMode: WaitForFirstConsumer
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: cache, namespace: storage}
spec:
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 200Mi}}
---
apiVersion: v1
kind: Pod
metadata: {name: cache, namespace: storage}
spec:
  containers:
  - name: web
    image: nginx:1.28-alpine
    volumeMounts: [{name: v, mountPath: /cache}]
  volumes: [{name: v, persistentVolumeClaim: {claimName: cache}}]
Y
kubectl patch pv archive-pv --type=json -p '[{"op":"remove","path":"/spec/claimRef"}]'
kubectl apply -f - <<'Y'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: archive, namespace: storage}
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: manual
  volumeName: archive-pv
  resources: {requests: {storage: 1Gi}}
---
apiVersion: v1
kind: Pod
metadata: {name: reader, namespace: storage}
spec:
  tolerations: [{key: dedicated, operator: Exists}]
  containers:
  - name: c
    image: busybox:1.37
    command: [sleep, 1d]
    volumeMounts: [{name: v, mountPath: /archive, readOnly: true}]
  volumes: [{name: v, persistentVolumeClaim: {claimName: archive}}]
Y
kubectl -n storage wait pod/cache pod/reader --for=condition=Ready --timeout=120s
```
A `Released` volume still remembers its old claim in `spec.claimRef`. Remove that, and the volume turns `Available` with its data untouched. The volume lives on `cka-worker`, so if you did task 8 first, `reader` also needs the toleration: a `Pending` Pod with a taint message tells you so.
