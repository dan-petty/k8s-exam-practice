# Find, contain and detect a bad workload: one answer

```bash
for d in resize thumbs convert; do echo "== $d"; kubectl -n intake exec deploy/$d -- ps; done
kubectl -n intake get deploy -o yaml | grep -n -B2 -A2 shadow
echo thumbs > ~/exam-lab/cks/suspect.txt
kubectl apply -f - <<'Y'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: quarantine, namespace: intake}
spec:
  podSelector: {matchLabels: {app: thumbs}}
  policyTypes: [Ingress, Egress]
Y
cat > ~/exam-lab/cks/falco-rule.yaml <<'Y'
- rule: Shadow file read in container
  desc: A process in a container opened the password file
  condition: >
    evt.type in (open, openat, openat2) and evt.is_open_read = true
    and fd.name = /etc/shadow and container.id != host
  output: "Shadow file read (process=%proc.name command=%proc.cmdline container=%container.name)"
  priority: WARNING
  tags: [filesystem]
Y
docker run --rm -v ~/exam-lab/cks:/w falcosecurity/falco:0.45.2 falco -V /w/falco-rule.yaml
```
`ps` and the Deployment show a program named `kworkerd`, a name that looks like a kernel thread, sending the file to an outside address. Contain first and investigate after: a deleted Pod takes its evidence along. In the exam, put your rule in `/etc/falco/falco_rules.local.yaml`, restart Falco and read its log.
