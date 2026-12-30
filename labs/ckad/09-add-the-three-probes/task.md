# Add the three probes

Deployment `web` in namespace `probes` runs nginx. Add these probes to its container:
- Startup: GET `/` on port 80, up to 30 tries, one every 2 seconds.
- Readiness: GET `/` on port 80 every 5 seconds, and unready after 2 failures.
- Liveness: the command `test -f /run/nginx.pid`, every 10 seconds, starting after 5 seconds.

## A quick look at the result

```bash
kubectl -n probes get pods
```
