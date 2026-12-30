# Apply a seccomp profile

The file `/var/lib/kubelet/seccomp/profiles/no-chmod.json` is on `cks-worker`. In namespace `runtime`, create two Pods with `busybox:1.37` that run `sleep 1d`:
- `locked` uses that profile.
- `plain` uses the container runtime's default profile.

Write the error that `chmod 777 /tmp` gives in `locked` to `~/exam-lab/cks/seccomp.txt`.

## A quick look at the result

```bash
kubectl -n runtime exec locked -- chmod 777 /tmp
```
