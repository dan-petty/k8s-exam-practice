# Encrypt Secrets in etcd: one answer

```bash
KEY=$(head -c 32 /dev/urandom | base64)
docker exec -i cks-control-plane sh -c 'mkdir -p /etc/kubernetes/enc && cat > /etc/kubernetes/enc/enc.yaml && chmod 600 /etc/kubernetes/enc/enc.yaml' <<Y
apiVersion: apiserver.config.k8s.io/v1
kind: EncryptionConfiguration
resources:
- resources: [secrets]
  providers:
  - secretbox:
      keys:
      - {name: key1, secret: $KEY}
  - identity: {}
Y
M=/etc/kubernetes/manifests/kube-apiserver.yaml
docker exec cks-control-plane cp $M /root/kube-apiserver-enc.bak
docker exec cks-control-plane sed -i \
  -e '/- kube-apiserver$/a\    - --encryption-provider-config=/etc/kubernetes/enc/enc.yaml' \
  -e '/^    volumeMounts:$/a\    - {name: enc, mountPath: /etc/kubernetes/enc, readOnly: true}' \
  -e '/^  volumes:$/a\  - {name: enc, hostPath: {path: /etc/kubernetes/enc, type: Directory}}' $M
until docker exec cks-control-plane pgrep -af 'kube-apiserver ' | grep -q encryption-provider; do sleep 3; done
until kubectl get --raw /readyz >/dev/null 2>&1; do sleep 3; done
kubectl get secrets -A -o json | kubectl replace -f - >/dev/null
```
The first provider in the list writes, and all of them can read. That's why `identity` comes last: old Secrets stay readable until you write them again with the last command. You need three edits in the manifest: the flag, the mount and the volume. Wait until the new process runs before you rewrite the Secrets, because the old one would store them in plain text again.
