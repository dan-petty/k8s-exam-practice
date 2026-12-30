# Expose a Deployment on a NodePort: one answer

```bash
kubectl -n web patch deploy portal --type=json -p '[{"op":"add","path":"/spec/template/spec/containers/0/ports","value":[{"name":"http","containerPort":80}]}]'
kubectl -n web rollout status deploy portal
kubectl apply -f - <<'Y'
apiVersion: v1
kind: Service
metadata: {name: portal, namespace: web}
spec:
  type: NodePort
  selector: {app: portal}
  ports:
  - {name: http, port: 8080, targetPort: http, nodePort: 30085}
Y
sleep 5
kubectl -n web get endpointslice -l kubernetes.io/service-name=portal \
  -o jsonpath='{range .items[*].endpoints[*]}{.addresses[0]}{"\n"}{end}' > ~/exam-lab/cka/endpoints.txt
```
`kubectl expose` can't set the node port, so write the YAML or edit it afterwards. Save the addresses after the rollout ends, because the Pods get new ones.
