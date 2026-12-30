# Init container and sidecar in one Pod

In namespace `media`, create a Pod `player` with a shared `emptyDir`.
- The init container `fetch` (`busybox:1.37`) writes `now playing` to `index.html` in it.
- The main container `web` (`nginx:1.28-alpine`) serves it from `/usr/share/nginx/html` and has the volume read-only.
- The native sidecar `ticker` (`busybox:1.37`) adds a line with the date to `log.txt` in it every 5 seconds.

## A quick look at the result

```bash
kubectl -n media exec player -c web -- curl -s localhost localhost/log.txt
```
