# Turn on audit logging

Set up audit logging on the API server.
- Policy at `/etc/kubernetes/audit/policy.yaml`, log at `/var/log/kubernetes/audit/audit.log`, both on the control plane node.
- Keep logs for 7 days, at most 2 old files, 50 MB each.
- Log everything done to Secrets at the `Metadata` level.
- Log creates, updates, patches and deletes of Deployments in `payments` at the `RequestResponse` level.
- Log nothing else.

## A quick look at the result

```bash
docker exec cks-control-plane tail -n 2 /var/log/kubernetes/audit/audit.log
```
