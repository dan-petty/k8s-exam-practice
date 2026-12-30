# shellcheck shell=bash
q k wait crd/playlists.media.lab.example --for=condition=Established --timeout=60s
until k -n crd get playlists >/dev/null 2>&1; do sleep 1; done
q k apply -f "$HERE/cluster-files/playlists.yaml"
