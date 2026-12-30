# Serve an Ingress over TLS

Namespace `shopfront` has a Service `shop` on port 80. The certificate and key are `~/exam-lab/cks/shop.crt` and `shop.key`. Create a TLS Secret `shop-tls` and an Ingress `shop` (class `traefik`) that serves `https://shop.lab.example` with that certificate.

## A quick look at the result

```bash
docker exec cks-worker curl -skv --noproxy shop.lab.example --resolve shop.lab.example:30443:127.0.0.1 https://shop.lab.example:30443/ 2>&1 | grep -E 'subject|HTTP/'
```
