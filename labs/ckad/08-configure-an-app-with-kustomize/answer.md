# Configure an app with Kustomize: one answer

```bash
mkdir -p ~/exam-lab/ckad/kustomize/staging && cd ~/exam-lab/ckad/kustomize/staging
cat > ns.yaml <<'Y'
apiVersion: v1
kind: Namespace
metadata: {name: staging}
Y
cat > kustomization.yaml <<'Y'
namespace: staging
resources: [ns.yaml, ../base]
configMapGenerator:
- name: banner-config
  literals: [TEXT=hello, COLOR=green]
labels:
- pairs: {env: staging}
replicas:
- {name: banner, count: 2}
Y
kubectl apply -k .
kubectl -n staging rollout status deploy banner --timeout=60s
sed -i.bak 's/COLOR=green/COLOR=blue/' kustomization.yaml
kubectl apply -k .
kubectl -n staging rollout status deploy banner --timeout=60s
```
The generated name ends in a hash of the content. New content gives a new name, so the Deployment changes and its Pods restart by themselves. The older `commonLabels` field also changes selectors, which isn't wanted here.
