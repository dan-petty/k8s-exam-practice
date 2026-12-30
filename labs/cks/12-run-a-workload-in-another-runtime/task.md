# Run a workload in another runtime

containerd on `cks-worker` has a second runtime handler beside `runc`. Find its name in the containerd config. Create a RuntimeClass `sandboxed` for it, and make Deployment `untrusted` in namespace `sandbox` use it.

## A quick look at the result

```bash
kubectl -n sandbox get pods -o custom-columns=NAME:.metadata.name,CLASS:.spec.runtimeClassName,STATUS:.status.phase
```
