# Repair a control plane

Use the cluster `cka-fix` (`kubectl config use-context kind-cka-fix`). `kubectl` gets no answer from it. Get the cluster working. Then scale Deployment `probe` in `default` to 2 replicas and make sure that both run. Switch back to `kind-cka` when you finish.

Get a shell on the node with `docker exec -it cka-fix-control-plane bash`.

## A quick look at the result

```bash
kubectl --context kind-cka-fix get pods -A
```
