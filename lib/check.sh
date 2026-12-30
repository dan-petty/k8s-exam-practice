# shellcheck shell=bash
# The scoring. A check.sh of a lab calls ok and guard, and this file turns the results into points.

kj() { kubectl --context "$CTX" "$@" 2>/dev/null; }

# ok: a result that you had to produce. guard: something that must stay true. A guard counts only
# when an ok of the same lab passes, so an untouched lab scores 0.
ok() {
  local d=$1; shift
  if "$@" >/dev/null 2>&1; then good=$((good + 1)); pos=$((pos + 1)); echo "   pass  $d"; else bad=$((bad + 1)); echo "   MISS  $d"; fi
}
guard() {
  local d=$1; shift
  if "$@" >/dev/null 2>&1; then good=$((good + 1)); echo "   pass  $d"; else bad=$((bad + 1)); echo "   MISS  $d"; fi
}
is() { [ "$1" = "$2" ]; }
not() { ! "$@"; }
# retry SECONDS COMMAND...: some results take a moment. LAB_RETRY replaces the seconds of each check.
retry() {
  local end=$(($(date +%s) + ${LAB_RETRY:-$1})); shift
  while ! "$@"; do [ "$(date +%s)" -ge "$end" ] && return 1; sleep 3; done
}
yes_can() { local s=$1; shift; [ "$(kj auth can-i "$@" --as="$s")" = yes ]; }
no_can() { local s=$1; shift; kj get --raw /readyz >/dev/null && [ "$(kj auth can-i "$@" --as="$s")" != yes ]; }

# check EXAM NUMBER...: print the result of each lab and the score.
check() {
  local exam=$1 n d out points total=0 max=0 pts good bad pos
  shift
  need kubectl docker helm
  for n in "$@"; do
    d="$(lab_dir "$exam" "$n")"
    points="$(field "$d/lab.yaml" points)" good=0 bad=0 pos=0
    out="$(mktemp)"
    # shellcheck source=/dev/null
    . "$d/check.sh" >"$out"
    if [ "$pos" -eq 0 ]; then good=0; fi
    pts=$((points * good * 10 / (good + bad + (good + bad == 0)))) total=$((total + pts)) max=$((max + points))
    echo "Task $n: $(field "$d/lab.yaml" title), $((pts / 10)).$((pts % 10)) of $points points"
    cat "$out"; rm -f "$out"
  done
  echo
  echo "Score: $((total / 10)).$((total % 10)) of $max"
}
