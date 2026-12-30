# Keep data when a Pod is replaced

Deployment `pad` in namespace `notes` loses `/data` whenever its Pod is replaced. Create a claim `pad-data` for 100Mi with the default class, mount it at `/data`, and write `keep me` to `/data/note.txt`. Then delete the Pod and make sure that the file is still there in the new one.

## A quick look at the result

```bash
kubectl -n notes exec deploy/pad -- cat /data/note.txt
```
