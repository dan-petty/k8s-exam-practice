# Require mutual TLS between Pods

Istio is installed. In namespace `mesh`, turn on sidecar injection for all workloads, and allow only mutual TLS traffic to them. Use the PeerAuthentication name `default`. The Pod `outsider` in `legacy-apps` stays outside the mesh, so it must lose its access to `accounts.mesh`, and `caller` must keep it.

## A quick look at the result

```bash
kubectl -n mesh exec deploy/caller -c c -- wget -qO- -T 3 http://accounts
```
