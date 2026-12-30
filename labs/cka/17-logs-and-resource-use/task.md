# Logs and resource use

1. The app in Deployment `billing` (namespace `logs`) writes to `/var/log/app/billing.log`, so `kubectl logs` shows nothing. Add a native sidecar, `log-tail`, with image `busybox:1.37`, that streams that file. Don't change what the `app` container runs.
2. Write the first 5 lines from the sidecar that contain `ERROR` to `~/exam-lab/cka/errors.txt`.
3. In namespace `busy`, write the name of the Pod that uses the most CPU to `~/exam-lab/cka/busiest.txt`.

## A quick look at the result

```bash
kubectl -n logs logs deploy/billing -c log-tail | head
```
