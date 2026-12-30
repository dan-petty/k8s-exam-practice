# Fix access to a Service: one answer

```bash
kubectl -n front get pods,endpointslices
kubectl -n front describe pod -l app=site | tail -5
kubectl -n front patch deploy site --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/readinessProbe/httpGet/path","value":"/"}]'
kubectl -n front patch svc site --type=json -p '[{"op":"replace","path":"/spec/ports/0/targetPort","value":"web"}]'
kubectl -n front rollout status deploy site --timeout=60s
kubectl -n front exec client -- wget -qO- -T 3 http://site
```
There are two faults. The probe asks for a page that doesn't exist, so no Pod becomes ready and the Service has no endpoints. And the Service targets a port called `http`, but the container names it `web`.
