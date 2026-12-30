# shellcheck shell=bash
# shellcheck disable=SC2016 # The shell in the container expands it.
ok "variables with the prefix" is "$(kj -n config exec app -- sh -c 'echo $UI_THEME$UI_PAGE_SIZE')" dark25
ok "token file" is "$(kj -n config exec app -- cat /etc/api/token)" s3cr3t
ok "only the owner can read it" is "$(kj -n config exec app -- stat -L -c %a /etc/api/token)" 400
ok "ConfigMap is immutable" is "$(kj -n config get cm ui -o jsonpath='{.immutable}')" true
