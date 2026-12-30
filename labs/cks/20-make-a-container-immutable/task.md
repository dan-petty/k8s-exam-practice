# Make a container immutable

Deployment `cachebox` in namespace `runtime` runs nginx. Make its root filesystem read-only and stop privilege escalation. nginx must still start, with writable space only where it needs some. That space must not outlive the Pod.

## A quick look at the result

```bash
kubectl -n runtime exec deploy/cachebox -- touch /usr/share/nginx/html/x
```
