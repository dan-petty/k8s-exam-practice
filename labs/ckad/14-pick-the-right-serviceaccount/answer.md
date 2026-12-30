# Pick the right ServiceAccount: one answer

```bash
kubectl -n robots logs deploy/lister --tail=1
kubectl -n robots logs deploy/lister --tail=1 | grep -oE 'system:serviceaccount:[a-z:-]+' > ~/exam-lab/ckad/denied.txt
kubectl -n robots get rolebindings,roles -o wide
for s in pod-reader cm-reader cm-editor; do
  echo "$s list=$(kubectl auth can-i list cm -n robots --as=system:serviceaccount:robots:$s) delete=$(kubectl auth can-i delete cm -n robots --as=system:serviceaccount:robots:$s)"
done
kubectl -n robots set serviceaccount deploy lister cm-reader
kubectl -n robots rollout status deploy lister --timeout=90s
```
`cm-editor` would work too, but it can also delete. The smallest right that does the job is the answer.
