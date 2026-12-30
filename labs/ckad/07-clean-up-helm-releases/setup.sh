# shellcheck shell=bash
q h -n tools install dashboard "$LAB/chart"
q h -n tools install old-metrics "$LAB/chart"
h -n tools install importer "$LAB/chart" --set image=nginx:9.9-missing --wait --timeout 5s >/dev/null 2>&1
