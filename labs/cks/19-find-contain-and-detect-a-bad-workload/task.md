# Find, contain and detect a bad workload

One Deployment in namespace `intake` reads the container's password file and tries to send it out.
1. Write the Deployment's name to `~/exam-lab/cks/suspect.txt`.
2. Cut all traffic to and from its Pods with a NetworkPolicy `quarantine` in `intake`. Leave the Pods running as evidence, and leave the other Deployments alone.
3. Write a Falco rule to `~/exam-lab/cks/falco-rule.yaml`. Its name is `Shadow file read in container`, and its priority is `WARNING`. It fires when a process in a container opens `/etc/shadow` for reading, and its output names the process and the container.

## A quick look at the result

```bash
docker run --rm -v ~/exam-lab/cks:/w falcosecurity/falco:latest falco -V /w/falco-rule.yaml
```
