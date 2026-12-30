# Run a workload in another runtime: one answer

```bash
docker exec cks-worker grep 'containerd.runtimes' /etc/containerd/config.toml
kubectl apply -f - <<'Y'
apiVersion: node.k8s.io/v1
kind: RuntimeClass
metadata: {name: sandboxed}
handler: test-handler
Y
kubectl -n sandbox patch deploy untrusted -p '{"spec":{"template":{"spec":{"runtimeClassName":"sandboxed"}}}}'
kubectl -n sandbox rollout status deploy untrusted
```
In the exam the handler is usually `runsc`, which is gVisor. You can confirm it with `kubectl exec <pod> -- dmesg`, which then shows gVisor's own start-up text. The handler here is only a second copy of runc, so it teaches the steps and gives no real isolation.
