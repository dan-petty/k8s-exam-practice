# Enforce the restricted Pod security standard

1. Make namespace `payments` enforce the `restricted` Pod security standard, at the version `latest`.
2. Deployment `gateway` breaks that standard. Change it until its 2 Pods run again under the rule. Keep the image.

## A quick look at the result

```bash
kubectl -n payments get pods
```
