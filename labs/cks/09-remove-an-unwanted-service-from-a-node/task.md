# Remove an unwanted service from a node

Something on `cks-worker` listens on TCP port 6667. Find the process and the systemd unit that starts it. Write the unit's name to `~/exam-lab/cks/unit.txt`. Stop it, make sure that it doesn't start again, and delete the unit file and the program.

## A quick look at the result

```bash
docker exec cks-worker ss -tlnp
```
