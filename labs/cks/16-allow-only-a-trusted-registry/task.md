# Allow only a trusted registry

Write a ValidatingAdmissionPolicy and its binding, both named `trusted-registry`. In namespaces labelled `images=trusted`, a Pod is refused unless every container and init container uses an image that starts with `registry.lab.example/`. The message is `image must come from registry.lab.example`. Other namespaces aren't affected. Label namespace `build` with `images=trusted`.

## A quick look at the result

```bash
kubectl -n build run t --image=nginx:1.28-alpine --dry-run=server
```
