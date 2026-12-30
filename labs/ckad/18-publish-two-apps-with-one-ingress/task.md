# Publish two apps with one Ingress

In namespace `store`, the Deployments `cart` and `catalog` listen on port 8080.
1. Create a ClusterIP Service for each, with the same name, on port 80.
2. Create an Ingress `store` (class `traefik`) for the host `store.lab.example`. `/cart` goes to `cart`, and everything else goes to `catalog`.

## A quick look at the result

```bash
docker exec ckad-control-plane curl -s -H 'Host: store.lab.example' localhost:30080/cart
```
