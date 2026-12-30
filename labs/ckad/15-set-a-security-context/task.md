# Set a security context

Recreate the Pod `edge` in namespace `secure` (`busybox:1.37`, running `sleep 1d`), so that:
- it runs as user 1000 and group 3000, and files in its volumes belong to group 2000
- the container can't gain more privileges, and has no capabilities apart from `NET_BIND_SERVICE`
- an `emptyDir` is mounted at `/work`

## A quick look at the result

```bash
kubectl -n secure exec edge -- sh -c 'id; ls -ld /work'
```
