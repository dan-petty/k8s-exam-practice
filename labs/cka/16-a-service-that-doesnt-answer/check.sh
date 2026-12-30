# shellcheck shell=bash
ok "client gets the page" retry 15 sh -c "kubectl --context kind-cka -n orders exec client -- wget -qO- -T 3 http://orders | grep -q 'orders ok'"
guard "Deployment and policy unchanged" is "$(kj -n orders get deploy orders -o jsonpath='{.metadata.generation}')$(kj -n orders get netpol orders-in -o jsonpath='{.metadata.generation}')" 11
