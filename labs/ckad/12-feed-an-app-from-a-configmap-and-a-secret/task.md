# Feed an app from a ConfigMap and a Secret

In namespace `config`:
1. Create a ConfigMap `ui` with `THEME=dark` and `PAGE_SIZE=25`, and a Secret `api` with `token=s3cr3t`.
2. Create a Pod `app` (`busybox:1.37`, running `sleep 1d`) that gets every key of `ui` as an environment variable with the prefix `UI_`, and the Secret as the file `/etc/api/token` that only its owner can read.
3. Make the ConfigMap immutable.

## A quick look at the result

```bash
kubectl -n config exec app -- sh -c 'env | grep UI_; ls -lL /etc/api; cat /etc/api/token'
```
