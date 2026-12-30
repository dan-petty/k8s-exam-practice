# Turn on audit logging: one answer

```bash
docker exec -i cks-control-plane sh -c 'mkdir -p /etc/kubernetes/audit /var/log/kubernetes/audit && cat > /etc/kubernetes/audit/policy.yaml' <<'Y'
apiVersion: audit.k8s.io/v1
kind: Policy
omitStages: [RequestReceived]
rules:
- level: Metadata
  resources: [{group: "", resources: [secrets]}]
- level: RequestResponse
  verbs: [create, update, patch, delete]
  resources: [{group: apps, resources: [deployments]}]
  namespaces: [payments]
- level: None
Y
M=/etc/kubernetes/manifests/kube-apiserver.yaml
docker exec cks-control-plane cp $M /root/kube-apiserver-audit.bak
docker exec cks-control-plane sed -i \
  -e '/- kube-apiserver$/a\    - --audit-policy-file=/etc/kubernetes/audit/policy.yaml\n    - --audit-log-path=/var/log/kubernetes/audit/audit.log\n    - --audit-log-maxage=7\n    - --audit-log-maxbackup=2\n    - --audit-log-maxsize=50' \
  -e '/^    volumeMounts:$/a\    - {name: audit, mountPath: /etc/kubernetes/audit, readOnly: true}\n    - {name: audit-log, mountPath: /var/log/kubernetes/audit}' \
  -e '/^  volumes:$/a\  - {name: audit, hostPath: {path: /etc/kubernetes/audit, type: Directory}}\n  - {name: audit-log, hostPath: {path: /var/log/kubernetes/audit, type: DirectoryOrCreate}}' $M
until docker exec cks-control-plane pgrep -af 'kube-apiserver ' | grep -q audit-policy-file; do sleep 3; done
until kubectl get --raw /readyz >/dev/null 2>&1; do sleep 3; done
```
The first rule that matches wins, so the closing `None` has to be last. Mount the log folder writable. Never log Secrets above `Metadata`, or their contents end up in the log.
