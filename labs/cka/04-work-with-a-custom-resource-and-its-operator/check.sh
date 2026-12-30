# shellcheck shell=bash
ok "explain text saved" grep -q 'finished backups to keep' "$LAB/keeplast.txt"
ok "schedule" is "$(kj -n data get bp nightly -o jsonpath='{.spec.schedule}')" "30 2 * * *"
ok "target and retention" is "$(kj -n data get bp nightly -o jsonpath='{.spec.target}{.spec.retention.keepLast}')" etcd7
S=system:serviceaccount:data:backup-operator
ok "operator can watch" yes_can $S watch backupplans.ops.lab.example -n data
ok "operator can update status" yes_can $S update backupplans.ops.lab.example --subresource=status -n data
guard "operator still can't delete" no_can $S delete backupplans.ops.lab.example -n data
