# shellcheck shell=bash
# The clusters of this exam: name:node image:worker nodes. The first one is the main cluster.
CLUSTERS="cks:kindest/node:v1.37.0:1"
# The images that the set-up loads into the main cluster.
IMAGES="nginx:1.28-alpine nginx:1.29-alpine nginxinc/nginx-unprivileged:1.28-alpine busybox:1.37 alpine:3.22 traefik:v3.6"
# The images that the tasks run with Docker.
TOOL_IMAGES="kubesec/kubesec:v2.15.0 aquasec/trivy:0.77.0 falcosecurity/falco:0.45.2 golang:1.25-alpine"
MINUTES=120
