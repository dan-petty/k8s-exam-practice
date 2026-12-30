# Make a StorageClass and reuse a released volume

Part A. Create a StorageClass `fast-keep` with the provisioner `rancher.io/local-path`. It keeps the volume when the claim is deleted, and binds only when a Pod needs it. Make it the only default class. In namespace `storage`, create a claim `cache` for 200Mi that names no class, and a Pod `cache` (`nginx:1.28-alpine`) that mounts it at `/cache`.

Part B. PersistentVolume `archive-pv` holds data, but its old claim was deleted. Without losing the data, bind it to a new claim `archive` in `storage`, and mount that read-only at `/archive` in a Pod `reader` (`busybox:1.37`, running `sleep 1d`).

## A quick look at the result

```bash
kubectl -n storage exec reader -- cat /archive/year.txt
```
