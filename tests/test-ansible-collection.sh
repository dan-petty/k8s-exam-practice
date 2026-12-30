#!/usr/bin/env bash
# Tests of the Ansible collection dan_petty.k8s_exam_practice (ansible/). The script builds the
# collection and installs the archive into a temporary collections path, as a consumer does. Then it
# checks the syntax of each play, reads the argument specs of each role and runs each test play of
# ansible/tests/ with the example inventory. No test reaches a host.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
failures=0

export ANSIBLE_HOME="$work/home"
export ANSIBLE_LOCAL_TEMP="$work/tmp"
export ANSIBLE_COLLECTIONS_PATH="$work/collections"
export ANSIBLE_NOCOLOR=1
inventory="$root/ansible/tests/inventory/example"

# check NAME COMMAND...: run COMMAND, and count a non-zero exit as a failure with its output.
check() {
  local name="$1"
  shift
  if "$@" >"$work/check.log" 2>&1; then
    echo "ok   $name"
  else
    echo "FAIL $name"
    sed 's/^/     /' "$work/check.log"
    failures=$((failures + 1))
  fi
}

check "build the collection" ansible-galaxy collection build "$root/ansible" --output-path "$work/build"
archive="$(find "$work/build" -name '*.tar.gz' -print -quit 2>/dev/null)"
check "install the archive" ansible-galaxy collection install "${archive:-no-archive}" -p "$work/collections"

for play in "$root"/ansible/playbooks/*.yml; do
  name="$(basename "$play" .yml)"
  check "syntax of the play $name" \
    ansible-playbook --syntax-check -i "$inventory" -e target_hosts=all "dan_petty.k8s_exam_practice.$name"
done

for role in "$root"/ansible/roles/*/; do
  name="$(basename "$role")"
  check "argument specs of the role $name" ansible-doc -t role "dan_petty.k8s_exam_practice.$name"
done

for test in "$root"/ansible/tests/*.yml; do
  check "test play $(basename "$test" .yml)" ansible-playbook -i "$inventory" "$test"
done

[ "$failures" -eq 0 ] || { echo "$failures failed"; exit 1; }
