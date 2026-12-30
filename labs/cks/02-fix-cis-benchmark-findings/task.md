# Fix CIS benchmark findings

A CIS benchmark run on this cluster failed these points. Fix them.
- On `cks-worker`, the kubelet accepts anonymous requests, and its authorization mode is `AlwaysAllow`. It should ask the API server.
- On `cks-control-plane`, profiling is on for the controller manager and the scheduler.

Get a shell on a node with `docker exec -it cks-worker bash`.

## A quick look at the result

```bash
docker exec cks-worker curl -sk -o /dev/null -w '%{http_code}\n' https://localhost:10250/pods
```
