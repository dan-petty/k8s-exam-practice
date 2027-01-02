# shellcheck shell=bash
R="$(docker run --rm -i kubesec/kubesec:v2.15.0 scan /dev/stdin 2>/dev/null < "$LAB/worker-fixed.yaml")"
SC=$(printf '%s' "$R" | grep -m1 '"score"' | tr -dc '0-9-')
ok "score is at least 8" test "${SC:-0}" -ge 8
guard "no critical findings" not sh -c "printf '%s' \"\$0\" | grep -q '\"critical\"'" "$R"
ok "same image and command" sh -c "grep -q 'image: *alpine:3.22' '$LAB/worker-fixed.yaml' && grep -q sleep '$LAB/worker-fixed.yaml'"
guard "no host access left" not grep -qE 'hostPID: true|hostPath|privileged: true' "$LAB/worker-fixed.yaml"
