# shellcheck shell=bash
ok "web reaches api" retry 15 kubectl --context kind-ckad -n chat exec web -- curl -sf -m 3 -o /dev/null api
ok "api reaches db" retry 15 kubectl --context kind-ckad -n chat exec api -- curl -sf -m 3 -o /dev/null db
guard "web can't reach db" not kj -n chat exec web -- curl -sf -m 3 -o /dev/null db
guard "policies are unchanged" is "$(kj -n chat get netpol -o jsonpath='{range .items[*]}{.metadata.generation}{end}')" 111
