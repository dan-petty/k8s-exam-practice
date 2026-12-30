# shellcheck shell=bash
# The clusters of this exam: name:node image:worker nodes. The first one is the main cluster.
CLUSTERS="cka:kindest/node:v1.37.0:3 cka-up:kindest/node:v1.36.1:0 cka-fix:kindest/node:v1.37.0:0"
# The images that the set-up loads into the main cluster.
IMAGES="nginx:1.28-alpine nginx:1.29-alpine busybox:1.37 traefik:v3.6 rancher/mirrored-metrics-server:v0.8.0"
IMAGES_cka_fix="nginx:1.29-alpine"
MINUTES=120
