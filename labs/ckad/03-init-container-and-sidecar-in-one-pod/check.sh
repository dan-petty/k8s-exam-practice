# shellcheck shell=bash
ok "web serves the page" retry 30 sh -c "kubectl --context kind-ckad -n media exec player -c web -- curl -s localhost | grep -q 'now playing'"
ok "sidecar is native" is "$(kj -n media get pod player -o jsonpath='{.spec.initContainers[?(@.name=="ticker")].restartPolicy}')" Always
ok "sidecar writes the log" retry 15 sh -c "kubectl --context kind-ckad -n media exec player -c web -- curl -sf localhost/log.txt | grep -q ."
ok "web can't write to the volume" is "$(kj -n media get pod player -o jsonpath='{.spec.containers[?(@.name=="web")].volumeMounts[?(@.mountPath=="/usr/share/nginx/html")].readOnly}')" true
