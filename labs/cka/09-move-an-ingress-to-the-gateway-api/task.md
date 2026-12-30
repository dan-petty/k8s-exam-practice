# Move an Ingress to the Gateway API

Ingress `store` in namespace `legacy` serves `store.lab.example`. Replace it with the Gateway API.
1. Create a Gateway `edge` in `legacy` with GatewayClass `traefik` and one HTTP listener, `web`, on port 80, for that host only.
2. Create an HTTPRoute `store` that sends the same paths to the same Services and ports.
3. Have the route add the request header `x-edge: gateway`.
4. Once the route answers, delete the Ingress.

## A quick look at the result

```bash
docker exec cka-worker curl -s -H 'Host: store.lab.example' localhost:30080/api/
```
