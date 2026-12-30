# shellcheck shell=bash
ok "image is under 20 MB" sh -c "[ \"\$(docker image inspect -f '{{.Size}}' status:1)\" -lt 20000000 ]"
ok "runs as 65532" sh -c "docker image inspect -f '{{.Config.User}}' status:1 | grep -q '^65532'"
ok "no token in the config or history" sh -c "docker image inspect status:1 >/dev/null && ! { docker image inspect status:1; docker history --no-trunc status:1; } | grep -q -e API_TOKEN -e lab-token"
ok "no shell" sh -c "docker image inspect status:1 >/dev/null && ! docker run --rm --entrypoint sh status:1 -c true"
ok "it starts" sh -c "id=\$(docker run -d status:1) && sleep 2 && r=\$(docker inspect -f '{{.State.Running}}' \$id); docker rm -f \$id; [ \"\$r\" = true ]"
