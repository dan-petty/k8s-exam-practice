# Keep Pods away from node metadata

Pods in namespace `apps` can read the node metadata service at `169.254.169.254`. Write one NetworkPolicy, `no-metadata`, that covers every Pod in `apps` and blocks only that address. All their other outgoing traffic, DNS included, must keep working. Don't restrict incoming traffic.

## A quick look at the result

```bash
kubectl -n apps exec tool -- wget -qO- -T 3 http://169.254.169.254
```
