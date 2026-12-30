# shellcheck shell=bash
ok "image prints the greeting" is "$(docker run --rm greeter:2.0 2>/dev/null)" "hello from lab, version 2.0"
ok "tar file holds the image" sh -c "tar -xOf '$LAB/greeter.tar' manifest.json | grep -q 'greeter:2.0'"
ok "version is a build argument" grep -qE '^ARG VERSION' "$LAB/greeter/Dockerfile"
