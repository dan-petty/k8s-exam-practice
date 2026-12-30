# Configure an app with Kustomize

The base in `~/exam-lab/ckad/kustomize/base` needs a ConfigMap `banner-config` that doesn't exist. Leave the base as it is. In `~/exam-lab/ckad/kustomize/staging`, write an overlay that:
- creates namespace `staging` and puts everything in it
- generates `banner-config` with `TEXT=hello` and `COLOR=green`
- adds the label `env: staging` to every object, but not to selectors
- sets 2 replicas

Apply it. Then change `COLOR` to `blue`, and apply it again so that the Pods get the new value.

## A quick look at the result

```bash
kubectl -n staging exec deploy/banner -- printenv COLOR
```
