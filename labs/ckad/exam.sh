# shellcheck shell=bash
# The clusters of this exam: name:node image:worker nodes. The first one is the main cluster.
CLUSTERS="ckad:kindest/node:v1.37.0:0"
# The images that the set-up loads into the main cluster.
IMAGES="nginx:1.28-alpine nginx:1.29-alpine busybox:1.37 traefik:v3.6"
MINUTES=120
