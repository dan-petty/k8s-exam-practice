# shellcheck shell=bash
ok "nothing listens on 6667" docker exec cks-worker sh -c "ss -tln | grep -q LISTEN && ! ss -tln | grep -q ':6667 '"
ok "unit file is gone" docker exec cks-worker test ! -e /etc/systemd/system/node-telemetry.service
ok "program is gone" docker exec cks-worker test ! -e /opt/telemetry/teld
ok "unit named" grep -q node-telemetry "$LAB/unit.txt"
