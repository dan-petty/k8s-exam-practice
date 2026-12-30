# Upgrade a control plane with kubeadm

Use the cluster `cka-up` (`kubectl config use-context kind-cka-up`). Its one node, `cka-up-control-plane`, runs v1.36.1. The v1.37.0 `kubeadm`, `kubelet` and `kubectl` are in `/opt/v1.37.0` on the node.

Upgrade the control plane, then the kubelet and kubectl, to v1.37.0. Leave the node schedulable. Switch back to `kind-cka` when you finish.

## A quick look at the result

```bash
kubectl --context kind-cka-up get nodes
```
