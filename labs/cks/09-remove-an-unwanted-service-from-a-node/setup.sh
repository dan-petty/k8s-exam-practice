# shellcheck shell=bash
docker run --rm --entrypoint cat busybox:1.37 /bin/busybox | docker exec -i "$WN" sh -c 'mkdir -p /opt/telemetry && cat > /opt/telemetry/teld && chmod 755 /opt/telemetry/teld'
docker exec -i "$WN" sh -c 'cat > /etc/systemd/system/node-telemetry.service && systemctl daemon-reload && systemctl enable -q --now node-telemetry' < "$HERE/node-files/node-telemetry.service" 2>/dev/null
