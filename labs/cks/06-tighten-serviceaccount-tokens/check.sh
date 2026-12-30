# shellcheck shell=bash
ok "default gives no token" is "$(kj -n vault get sa default -o jsonpath='{.automountServiceAccountToken}')" false
ok "fetcher gives no token by itself" is "$(kj -n vault get sa fetcher -o jsonpath='{.automountServiceAccountToken}')" false
ok "client uses fetcher" is "$(kj -n vault get pod client -o jsonpath='{.spec.serviceAccountName}')" fetcher
ok "no standard token in the Pod" kj -n vault exec client -- sh -c "! test -e /var/run/secrets/kubernetes.io/serviceaccount/token"
ok "audience and lifetime" is "$(kj -n vault get pod client -o jsonpath='{.spec.volumes[*].projected.sources[*].serviceAccountToken.audience} {.spec.volumes[*].projected.sources[*].serviceAccountToken.expirationSeconds}')" "vault 600"
ok "token is there" kj -n vault exec client -- test -s /var/run/secrets/vault/token
