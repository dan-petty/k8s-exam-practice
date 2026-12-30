# Open a path through NetworkPolicies

In namespace `chat`, `web` should reach `api`, and `api` should reach `db`. Nothing else may connect. The NetworkPolicies are right, and you may not change them or the Services. Make the traffic work by changing the Pods' labels.

## A quick look at the result

```bash
kubectl -n chat exec web -- curl -s -m 3 -o /dev/null -w '%{http_code}\n' api
```
