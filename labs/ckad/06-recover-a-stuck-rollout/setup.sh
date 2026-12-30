# shellcheck shell=bash
q k -n release rollout status deploy portal --timeout=90s
q k -n release set image deploy/portal web=nginx:1.29-alpine
q k -n release rollout status deploy portal --timeout=90s
q k -n release set image deploy/portal web=nginx:1.29-alpin
