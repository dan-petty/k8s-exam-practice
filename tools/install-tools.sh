#!/usr/bin/env bash
# Installs kind, kubectl and Helm at the pinned versions into a folder, for the virtual machine of
# ansible/roles/lab_vm and for CI. It checks each download against the checksum that the project
# publishes. Docker comes from your system. Usage: tools/install-tools.sh FOLDER
set -euo pipefail

# renovate: datasource=github-releases depName=kubernetes-sigs/kind
KIND_VERSION=v0.33.0
# renovate: datasource=github-releases depName=kubernetes/kubernetes
KUBECTL_VERSION=v1.37.4
# renovate: datasource=github-releases depName=helm/helm
HELM_VERSION=v3.22.2

target=${1:?Usage: tools/install-tools.sh FOLDER}
case "$(uname -m)" in
  x86_64) arch=amd64 ;;
  aarch64 | arm64) arch=arm64 ;;
  *) echo "There is no download for $(uname -m)." >&2; exit 1 ;;
esac
[ "$(uname -s)" = Linux ] || { echo "This script is for Linux. On a Mac: brew install kind kubectl helm" >&2; exit 1; }

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

# fetch URL CHECKSUM_URL NAME: download a file and compare it with its published SHA-256 sum.
fetch() {
  curl -fsSL --retry 3 -o "$work/$3" "$1"
  local sum
  sum="$(curl -fsSL --retry 3 "$2" | awk 'NR == 1 { print $1 }')"
  echo "$sum  $work/$3" | sha256sum --check --quiet
}

kind="https://github.com/kubernetes-sigs/kind/releases/download/$KIND_VERSION/kind-linux-$arch"
fetch "$kind" "$kind.sha256sum" kind
kubectl="https://dl.k8s.io/release/$KUBECTL_VERSION/bin/linux/$arch/kubectl"
fetch "$kubectl" "$kubectl.sha256" kubectl
helm="https://get.helm.sh/helm-$HELM_VERSION-linux-$arch.tar.gz"
fetch "$helm" "$helm.sha256sum" helm.tar.gz
tar -xzf "$work/helm.tar.gz" -C "$work" "linux-$arch/helm"

mkdir -p "$target"
install -m 0755 "$work/kind" "$work/kubectl" "$work/linux-$arch/helm" "$target/"
"$target/kind" version
"$target/kubectl" version --client
"$target/helm" version --short
