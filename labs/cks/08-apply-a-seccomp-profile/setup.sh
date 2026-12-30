# shellcheck shell=bash
docker exec "$WN" mkdir -p /var/lib/kubelet/seccomp/profiles
docker exec -i "$WN" sh -c 'cat > /var/lib/kubelet/seccomp/profiles/no-chmod.json' < "$HERE/node-files/no-chmod.json"
