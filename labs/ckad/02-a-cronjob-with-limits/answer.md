# A CronJob with limits: one answer

```bash
kubectl apply -f - <<'Y'
apiVersion: batch/v1
kind: CronJob
metadata: {name: digest, namespace: reports}
spec:
  schedule: "*/15 * * * *"
  concurrencyPolicy: Forbid
  successfulJobsHistoryLimit: 2
  failedJobsHistoryLimit: 1
  jobTemplate:
    spec:
      activeDeadlineSeconds: 30
      backoffLimit: 1
      template:
        spec:
          restartPolicy: Never
          containers: [{name: digest, image: "busybox:1.37", command: [date]}]
Y
kubectl -n reports create job digest-now --from=cronjob/digest
```
Mind the levels. The deadline and the retries belong to the Job, and the history limits belong to the CronJob. `kubectl create cronjob ... --dry-run=client -o yaml` gives you a start.
