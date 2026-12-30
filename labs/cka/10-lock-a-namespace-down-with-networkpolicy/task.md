# Lock a namespace down with NetworkPolicy

In namespace `finance`:
1. Deny all incoming traffic to every Pod. Name the policy `default-deny`.
2. Let Pods labelled `role=web` in namespaces labelled `team=frontend` reach the `ledger` Pods on TCP 80. Name the policy `ledger-from-frontend`.

Nothing else may get through.

## A quick look at the result

```bash
kubectl -n frontend exec allowed -- wget -qO- -T 3 ledger.finance
```
