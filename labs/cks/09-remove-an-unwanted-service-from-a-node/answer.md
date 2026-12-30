# Remove an unwanted service from a node: one answer

```bash
docker exec cks-worker ss -tlnp
PID=$(docker exec cks-worker ss -tlnp | grep ':6667 ' | grep -oE 'pid=[0-9]+' | head -1 | cut -d= -f2)
docker exec cks-worker readlink /proc/$PID/exe
docker exec cks-worker cat /proc/$PID/cgroup
docker exec cks-worker systemctl disable --now node-telemetry
docker exec cks-worker rm -f /etc/systemd/system/node-telemetry.service /opt/telemetry/teld
docker exec cks-worker systemctl daemon-reload
echo node-telemetry.service > ~/exam-lab/cks/unit.txt
```
`ss -tlnp` gives the process, and `systemctl status <pid>` or the process's cgroup gives the unit. If you only kill the process, `Restart=always` brings it back.
