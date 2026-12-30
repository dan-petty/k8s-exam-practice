# shellcheck shell=bash
ok "Secret has the TLS type" is "$(kj -n shopfront get secret shop-tls -o jsonpath='{.type}')" kubernetes.io/tls
ok "answers over HTTPS with the right certificate" retry 15 sh -c "docker exec cks-worker curl -skv --noproxy shop.lab.example -m 5 --resolve shop.lab.example:30443:127.0.0.1 https://shop.lab.example:30443/ 2>&1 | grep -q 'CN=shop.lab.example'"
ok "page is served" sh -c "docker exec cks-worker curl -sk --noproxy shop.lab.example -m 5 --resolve shop.lab.example:30443:127.0.0.1 https://shop.lab.example:30443/ | grep -qi nginx"
