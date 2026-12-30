# Install, upgrade and roll back with Helm: one answer

```bash
cd ~/exam-lab/cka
helm install intranet ./chart -n helm-lab --create-namespace --set replicaCount=3
helm upgrade intranet ./chart -n helm-lab --reuse-values --set image.tag=1.29-alpine
helm rollback intranet 1 -n helm-lab
helm history intranet -n helm-lab > ~/exam-lab/cka/helm-history.txt
```
Without `--reuse-values`, the upgrade goes back to the chart's 1 replica. A rollback makes a new revision, so you end at 3 and not at 1.
