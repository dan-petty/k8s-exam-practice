# A Service that doesn't answer

In namespace `orders`, the Pod `client` should get `orders ok` from `http://orders`. It gets nothing. Fix it by changing the Service only. Leave the Deployment, the ConfigMap and the NetworkPolicy alone.

## A quick look at the result

```bash
kubectl -n orders exec client -- wget -qO- -T 3 http://orders
```
