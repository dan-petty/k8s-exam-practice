# Serve an Ingress over TLS: one answer

```bash
cd ~/exam-lab/cks
kubectl -n shopfront create secret tls shop-tls --cert=shop.crt --key=shop.key
kubectl -n shopfront create ingress shop --class=traefik --rule='shop.lab.example/*=shop:80,tls=shop-tls'
```
The `/*` in the rule makes the path type `Prefix`. The Secret has to be in the same namespace as the Ingress.
