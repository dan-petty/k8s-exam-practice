# A CronJob with limits

In namespace `reports`, create a CronJob `digest` with `busybox:1.37` that runs `date` every 15 minutes.
- A new run is skipped while the last one still runs.
- A Job stops after 30 seconds and is tried again once at most.
- Keep the last 2 finished Jobs and 1 failed one.

Then start one run by hand, as a Job named `digest-now`.

## A quick look at the result

```bash
kubectl -n reports logs job/digest-now
```
