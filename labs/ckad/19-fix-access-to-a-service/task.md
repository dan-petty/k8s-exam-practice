# Fix access to a Service

In namespace `front`, the Pod `client` can't open `http://site`. Find out why and fix it in the Deployment and the Service. The app has no page `/healthz` and doesn't need one.

## A quick look at the result

```bash
kubectl -n front exec client -- wget -qO- -T 3 http://site
```
