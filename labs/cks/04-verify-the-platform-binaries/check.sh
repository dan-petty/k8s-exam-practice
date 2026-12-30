# shellcheck shell=bash
ok "the changed binary is gone" not test -e "$LAB/binaries/kubelet"
guard "the good ones are kept" test -e "$LAB/binaries/kubeadm" -a -e "$LAB/binaries/kubectl"
