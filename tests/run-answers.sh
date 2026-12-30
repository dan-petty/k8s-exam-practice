#!/usr/bin/env bash
# Proves that the labs work: builds them, checks that an untouched lab scores 0, runs the commands of
# each answer.md and checks that the score is full. It needs what ./lab needs, and it leaves the
# clusters in place for a look. Usage: tests/run-answers.sh EXAM [LAB NUMBER...]
set -uo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
exam=${1:?Usage: tests/run-answers.sh EXAM [LAB NUMBER...]}
shift
export KUBECONFIG="$HOME/exam-lab/kubeconfig"

"$root/lab" up "$exam" "$@" || exit 1

echo "== Before any work"
before="$(LAB_RETRY=1 "$root/lab" check "$exam" "$@")"
if ! grep -q '^Score: 0.0 of' <<<"$before"; then
  echo "$before" | grep -v ', 0.0 of' | grep -A20 '^Task'
  echo "An untouched lab must score 0."
  exit 1
fi
echo "${before##*$'\n'}"

labs=("$@")
if [ $# -eq 0 ]; then
  for d in "$root/labs/$exam"/[0-9]*/; do d="$(basename "$d")"; labs+=("$((10#${d%%-*}))"); done
fi
for n in "${labs[@]}"; do
  for d in "$root/labs/$exam/$(printf '%02d' "$n")"-*/; do
    echo "== Answer $n"
    # The bash blocks of the answer, in a shell of its own, as a person would paste them.
    awk '/^```bash$/ { on = 1; next } /^```$/ { on = 0 } on' "$d/answer.md" | (cd "$HOME" && bash) >"/tmp/answer-$exam-$n.log" 2>&1 ||
      echo "   The last command of answer $n ended with an error (/tmp/answer-$exam-$n.log)."
  done
done

echo "== After the answers"
after="$("$root/lab" check "$exam" "$@")"
echo "$after"
max="$(sed -n 's/^Score: .* of //p' <<<"$after")"
grep -q "^Score: $max.0 of $max\$" <<<"$after"
