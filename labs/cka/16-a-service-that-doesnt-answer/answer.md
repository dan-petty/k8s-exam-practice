# A Service that doesn't answer: one answer

```bash
kubectl -n orders get endpointslice -l kubernetes.io/service-name=orders
kubectl -n orders get pods --show-labels
kubectl -n orders get svc orders -o yaml
kubectl -n orders get cm site -o yaml
kubectl -n orders patch svc orders -p '{"spec":{"selector":{"tier":"backend"},"ports":[{"port":80,"targetPort":8081}]}}'
sleep 3
kubectl -n orders exec client -- wget -qO- -T 3 http://orders
```
There are two faults again. The empty endpoint list shows the wrong label (`back-end`), and once endpoints appear, the target port is wrong too: nginx listens on 8081. Start with the endpoints every time a Service is silent.
