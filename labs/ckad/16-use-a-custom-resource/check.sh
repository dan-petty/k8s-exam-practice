# shellcheck shell=bash
ok "ana's objects" is "$(tr -d '[:space:]' 2>/dev/null < "$LAB/ana.txt")" focus
ok "shuffle is off" is "$(kj -n crd get pl morning -o jsonpath='{.spec.shuffle}')" false
ok "evening" is "$(kj -n crd get pl evening -o jsonpath='{.spec.owner}{.spec.tracks[0].title}{.spec.tracks[0].seconds}')" anaJazz240
