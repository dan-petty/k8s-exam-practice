# shellcheck shell=bash
# A pretend metadata service: its address lives on the control plane node, and the worker gets a route to it.
docker exec "$CP" ip addr add 169.254.169.254/32 dev lo
docker exec "$WN" ip route add 169.254.169.254/32 via "$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' "$CP")"
