# shellcheck shell=bash
docker exec cka-worker sh -c 'mkdir -p /mnt/archive && echo "ledger-2026" > /mnt/archive/year.txt'
q k -n storage wait pvc/old-claim --for=jsonpath='{.status.phase}'=Bound --timeout=60s
q k -n storage delete pvc old-claim
