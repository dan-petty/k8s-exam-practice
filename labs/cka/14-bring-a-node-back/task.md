# Bring a node back

Node `cka-worker3` is `NotReady`. Find out why and fix it, so that the node is `Ready` and stays so after a restart of the node. Write the reason that the kubelet's log gave to `~/exam-lab/cka/node.txt`, in a line.

Get a shell on the node with `docker exec -it cka-worker3 bash`.

## A quick look at the result

```bash
kubectl get nodes
```
