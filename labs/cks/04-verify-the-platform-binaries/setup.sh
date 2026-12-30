# shellcheck shell=bash
mkdir -p "$LAB/binaries"
for b in kubeadm kubelet kubectl; do docker cp -q "$CP:/usr/bin/$b" "$LAB/binaries/$b"; done
( cd "$LAB/binaries" && if command -v sha512sum >/dev/null; then sha512sum kubeadm kubelet kubectl; else shasum -a 512 kubeadm kubelet kubectl; fi ) > "$LAB/checksums.txt"
chmod u+w "$LAB/binaries/kubelet"; printf '\0' >> "$LAB/binaries/kubelet"
