# Pick the right ServiceAccount

Deployment `lister` in namespace `robots` lists ConfigMaps, and its log shows that it isn't allowed to. The namespace already has ServiceAccounts with different rights. Use the one that gives the app what it needs and no more. Don't create or change any role or binding. Write the user name from the log's error to `~/exam-lab/ckad/denied.txt`.

## A quick look at the result

```bash
kubectl -n robots logs deploy/lister --tail=2
```
