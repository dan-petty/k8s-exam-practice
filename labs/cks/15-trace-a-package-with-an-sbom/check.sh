# shellcheck shell=bash
ok "SBOM is SPDX" grep -q 'spdxVersion' "$LAB/nginx.spdx.json"
ok "SBOM lists the package" grep -q libcrypto3 "$LAB/nginx.spdx.json"
ok "the right images" is "$(sort "$LAB/affected.txt" 2>/dev/null | grep . | tr '\n' ' ')" "alpine:3.22 nginx:1.28-alpine "
