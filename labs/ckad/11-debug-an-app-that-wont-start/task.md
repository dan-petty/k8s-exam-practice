# Debug an app that won't start

Deployment `importer` in namespace `broken` never becomes ready.
1. Write the message that the app logs when it crashes to `~/exam-lab/ckad/crash.txt`.
2. Fix the Deployment until its Pod is ready. Don't change the ConfigMap `app` or the container's command.

## A quick look at the result

```bash
kubectl -n broken get pods
```
