# Publish two apps with one Ingress: one answer

```bash
kubectl -n store expose deploy cart --port=80 --target-port=8080
kubectl -n store expose deploy catalog --port=80 --target-port=8080
kubectl -n store create ingress store --class=traefik \
  --rule='store.lab.example/cart*=cart:80' \
  --rule='store.lab.example/*=catalog:80'
```
A `*` at the end of the path gives the path type `Prefix`. Without it you get `Exact`, and `/cart/1` would go to the wrong app.
