# shellcheck shell=bash
ok "3 replicas" is "$(kj -n prod get deploy prod-catalog -o jsonpath='{.spec.replicas}')" 3
ok "image 1.29" is "$(kj -n prod get deploy prod-catalog -o jsonpath='{.spec.template.spec.containers[0].image}')" nginx:1.29-alpine
guard "base unchanged" grep -q 'replicas: 1' "$LAB/kustomize/base/deployment.yaml"
ok "overlay renders the Namespace" sh -c "kubectl kustomize '$LAB/kustomize/prod' | grep -q '^kind: Namespace'"
