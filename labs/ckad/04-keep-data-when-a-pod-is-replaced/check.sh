# shellcheck shell=bash
ok "claim is bound" is "$(kj -n notes get pvc pad-data -o jsonpath='{.status.phase} {.spec.resources.requests.storage}')" "Bound 100Mi"
ok "mounted from the claim" sh -c "kubectl --context kind-ckad -n notes get deploy pad -o yaml | grep -q 'claimName: pad-data'"
ok "file is there" retry 20 sh -c "kubectl --context kind-ckad -n notes exec deploy/pad -- cat /data/note.txt | grep -q 'keep me'"
