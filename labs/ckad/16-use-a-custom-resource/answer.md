# Use a custom resource: one answer

```bash
kubectl api-resources --api-group=media.lab.example
kubectl explain playlist.spec --recursive
kubectl -n crd get playlists -o jsonpath='{range .items[?(@.spec.owner=="ana")]}{.metadata.name}{"\n"}{end}' > ~/exam-lab/ckad/ana.txt
kubectl -n crd patch playlist morning --type=merge -p '{"spec":{"shuffle":false}}'
kubectl apply -f - <<'Y'
apiVersion: media.lab.example/v1alpha1
kind: Playlist
metadata: {name: evening, namespace: crd}
spec:
  owner: ana
  tracks: [{title: Jazz, seconds: 240}]
Y
```
Custom resources don't take the default patch type, so add `--type=merge`. `kubectl edit` works as usual.
