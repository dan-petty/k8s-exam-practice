# A Kustomize overlay: one answer

```bash
mkdir -p ~/exam-lab/cka/kustomize/prod && cd ~/exam-lab/cka/kustomize/prod
cat > namespace.yaml <<'Y'
apiVersion: v1
kind: Namespace
metadata:
  name: prod
Y
cat > kustomization.yaml <<'Y'
namespace: prod
resources:
- namespace.yaml
- ../base
namePrefix: prod-
replicas:
- {name: catalog, count: 3}
images:
- {name: nginx, newTag: 1.29-alpine}
Y
kubectl apply -k .
```
`namePrefix` leaves a Namespace object's own name alone, so the namespace stays `prod`. Preview with `kubectl kustomize .` before you apply.
