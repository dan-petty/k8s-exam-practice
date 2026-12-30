# shellcheck shell=bash
ok "class settings" is "$(kj get sc fast-keep -o jsonpath='{.provisioner} {.reclaimPolicy} {.volumeBindingMode}')" "rancher.io/local-path Retain WaitForFirstConsumer"
ok "only default class" is "$(kj get sc -o jsonpath='{range .items[?(@.metadata.annotations.storageclass\.kubernetes\.io/is-default-class=="true")]}{.metadata.name} {end}')" "fast-keep "
ok "cache claim is bound with the default class" is "$(kj -n storage get pvc cache -o jsonpath='{.status.phase} {.spec.storageClassName}')" "Bound fast-keep"
ok "cache Pod mounts it" sh -c "kubectl --context kind-cka -n storage exec cache -- sh -c 'grep -q \" /cache \" /proc/mounts'"
ok "archive claim is bound to archive-pv" is "$(kj -n storage get pvc archive -o jsonpath='{.status.phase} {.spec.volumeName}')" "Bound archive-pv"
ok "data is still there" is "$(kj -n storage exec reader -- cat /archive/year.txt)" ledger-2026
guard "mounted read-only" not kj -n storage exec reader -- touch /archive/x
