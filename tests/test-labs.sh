#!/usr/bin/env bash
# The tests that need no cluster: each lab is complete, the catalog is current, and the command `lab`
# refuses what it should refuse. Run it from anywhere: tests/test-labs.sh. tests/run-answers.sh runs the
# labs for real.
set -uo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
failures=0

# check NAME COMMAND...: run COMMAND, and count a non-zero exit as a failure with its output.
check() {
  local name=$1
  shift
  if "$@" >"$work/log" 2>&1; then echo "ok   $name"; else
    echo "FAIL $name"; sed 's/^/     /' "$work/log"; failures=$((failures + 1))
  fi
}
prints() { local want=$1 out; shift; out="$("$@" 2>&1)"; grep -q -- "$want" <<<"$out"; }
fails() { ! "$@"; }

check "each lab is complete and labs/catalog.json is current" python3 "$root/tools/build-catalog.py" --check
for f in "$root"/labs/*/[0-9]*/*.sh "$root"/labs/*/addons/*.sh; do bash -n "$f" || failures=$((failures + 1)); done
answers() { awk '/^```bash$/ { on = 1; next } /^```$/ { on = 0 } on' "$1" | bash -n; }
for f in "$root"/labs/*/[0-9]*/answer.md; do answers "$f" || { echo "FAIL syntax of $f"; failures=$((failures + 1)); }; done

check "list names the labs" prints "Bring a node back" "$root/lab" list cka
check "task prints a task" prints "cka-worker3" "$root/lab" task cka 14
check "answer needs a number" fails "$root/lab" answer cka
check "a wrong exam is refused" fails "$root/lab" up cke
check "a wrong number is refused" fails "$root/lab" task cka 99
check "a number is a number" fails "$root/lab" check cka fourteen

# A container that has the Docker socket controls the whole computer, and a moving tag can hold another
# program tomorrow. So no command hands the socket over, and each scanner has one full version in all
# files. The manifest of cks 17 names the socket, because the task is to take it out.
scanners() { (cd "$root" && grep -rnoE '(\.com/(r/)?)?(aquasec(urity)?/trivy|kubesec/kubesec|falcosecurity/falco)[a-z-]*(:[a-z0-9_.-]*[a-z0-9])?' labs) | grep -v '\.com/'; }
check "no command of a lab gives an image the Docker socket" fails grep -rnE -- '(-[a-z]*v|--volume|--mount)[ =]*[^ ]*/(docker|podman|containerd)\.sock' "$root/labs"
check "each scanner has a full version" fails grep -vE ':v?[0-9]+\.[0-9]+\.[0-9]+$' < <(scanners)
check "each scanner has the same version in all files" test -z "$(scanners | cut -d: -f3- | sort -u | cut -d: -f1 | uniq -d)"

# The labs must never use the kubeconfig of the user. A stand-in for kubectl writes down which one it gets.
mkdir "$work/bin"
# shellcheck disable=SC2016 # The stand-in expands it.
printf '#!/bin/sh\necho "$KUBECONFIG" >>"%s/seen"\n' "$work" >"$work/bin/kubectl"
printf '#!/bin/sh\nexit 1\n' | tee "$work/bin/docker" "$work/bin/helm" >"$work/bin/kind"
chmod +x "$work"/bin/*
HOME="$work/home" KUBECONFIG="$work/mine" LAB_RETRY=0 PATH="$work/bin:$PATH" "$root/lab" check cka 1 >/dev/null 2>&1
check "only the kubeconfig of the labs is used" test "$(sort -u "$work/seen")" = "$work/home/exam-lab/kubeconfig"

[ "$failures" -eq 0 ] || { echo "$failures failed"; exit 1; }
