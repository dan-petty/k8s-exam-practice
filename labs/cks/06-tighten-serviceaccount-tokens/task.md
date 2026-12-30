# Tighten ServiceAccount tokens

In namespace `vault`:
1. Pods that use the `default` ServiceAccount must get no API token.
2. Create a ServiceAccount `fetcher`, also with no automatic token.
3. Recreate the Pod `client` (`busybox:1.37`, running `sleep 1d`) with `fetcher`. Mount a projected token at `/var/run/secrets/vault/token`, with the audience `vault` and a lifetime of 10 minutes.

## A quick look at the result

```bash
kubectl -n vault exec client -- cat /var/run/secrets/vault/token
```
