# shellcheck shell=bash
# The helpers that the command `lab` and the files of each lab use.

# Everything runs with a kubeconfig of its own, so no command here can reach your other clusters.
LAB_HOME="$HOME/exam-lab"
export KUBECONFIG="$LAB_HOME/kubeconfig"

die() { echo "$*" >&2; exit 1; }

need() {
  local t
  for t in "$@"; do command -v "$t" >/dev/null || die "Please install $t first (README.md, \"What you need\")."; done
}

# field FILE KEY: the value of one line `KEY: value` of a lab.yaml.
field() { sed -n "s/^$2: *//p" "$1"; }
# list_field FILE KEY: the words of a line `KEY: [a, b]`.
list_field() { field "$1" "$2" | tr -d '[],'; }

# kubectl and helm on the main cluster of the exam.
k() { kubectl --context "$CTX" "$@"; }
h() { helm --kube-context "$CTX" "$@"; }

# lab_dir EXAM NUMBER: the folder of one lab.
lab_dir() {
  local d
  for d in "$ROOT/labs/$1/$(printf '%02d' "$((10#$2))")"-*/; do [ -d "$d" ] && { printf '%s' "${d%/}"; return; }; done
  die "There is no lab $2 in $1. Run: ./lab list $1"
}

# q COMMAND...: run a set-up step quietly, and say so when it fails.
SETUP_FAILED=0
q() { "$@" >/dev/null || { SETUP_FAILED=1; echo "Set-up step failed: $*" >&2; }; }
