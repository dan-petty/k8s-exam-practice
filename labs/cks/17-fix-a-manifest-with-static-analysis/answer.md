# Fix a manifest with static analysis: one answer

```bash
cd ~/exam-lab/cks
docker run --rm -i kubesec/kubesec:v2.15.0 scan /dev/stdin < worker.yaml || true
cat > worker-fixed.yaml <<'Y'
apiVersion: v1
kind: Pod
metadata:
  name: worker
  namespace: build
spec:
  serviceAccountName: worker
  automountServiceAccountToken: false
  containers:
  - name: worker
    image: alpine:3.22
    command: [sleep, "86400"]
    resources:
      requests: {cpu: 50m, memory: 32Mi}
      limits: {cpu: 100m, memory: 64Mi}
    securityContext:
      runAsNonRoot: true
      runAsUser: 10001
      runAsGroup: 10001
      allowPrivilegeEscalation: false
      readOnlyRootFilesystem: true
      capabilities: {drop: [ALL]}
      seccompProfile: {type: RuntimeDefault}
Y
docker run --rm -i kubesec/kubesec:v2.15.0 scan /dev/stdin < worker-fixed.yaml
```
Take the dangerous settings out first: `privileged`, `SYS_ADMIN`, `hostPID` and the Docker socket. Then add the limits and the security settings that the scan lists as advice.
