# Clean up Helm releases: one answer

```bash
helm -n tools list -a
helm -n tools uninstall importer
helm -n tools uninstall old-metrics
helm -n tools upgrade dashboard ~/exam-lab/ckad/chart --set replicas=2 --set image=nginx:1.29-alpine
helm -n tools get values dashboard > ~/exam-lab/ckad/values.yaml
```
Use `-a` with `helm list` as a habit in Helm 3, because it hides some releases by default, such as pending ones. Helm 4 has no `-a`: it lists every release, so leave the flag out there.
