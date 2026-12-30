# Expose a Deployment on a NodePort

Deployment `portal` in namespace `web` runs nginx on port 80, but its container declares no port.
1. Add a container port named `http`.
2. Create a Service `portal` of type NodePort: port 8080, target the port by its name, node port 30085.
3. Write the ready endpoint addresses, one a line, to `~/exam-lab/cka/endpoints.txt`.

## A quick look at the result

```bash
docker exec cka-worker curl -sI localhost:30085
```
