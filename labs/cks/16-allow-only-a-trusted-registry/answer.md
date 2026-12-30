# Allow only a trusted registry: one answer

```bash
kubectl label ns build images=trusted
kubectl apply -f - <<'Y'
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicy
metadata: {name: trusted-registry}
spec:
  failurePolicy: Fail
  matchConstraints:
    resourceRules:
    - {apiGroups: [""], apiVersions: [v1], operations: [CREATE, UPDATE], resources: [pods]}
  validations:
  - expression: >-
      (object.spec.containers + object.spec.?initContainers.orValue([]))
      .all(c, c.image.startsWith('registry.lab.example/'))
    message: image must come from registry.lab.example
---
apiVersion: admissionregistration.k8s.io/v1
kind: ValidatingAdmissionPolicyBinding
metadata: {name: trusted-registry}
spec:
  policyName: trusted-registry
  validationActions: [Deny]
  matchResources:
    namespaceSelector: {matchLabels: {images: trusted}}
Y
sleep 5
kubectl -n build run t --image=nginx:1.28-alpine --dry-run=server || true
```
Keep the slash at the end of the prefix, because `registry.lab.example.evil.com` would pass without it. A policy does nothing until a binding points at it. The older way to do this is the `ImagePolicyWebhook` admission plugin, so read that page once too.
