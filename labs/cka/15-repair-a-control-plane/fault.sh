# shellcheck shell=bash
q kubectl --context kind-cka-fix create deployment probe --image=nginx:1.29-alpine --replicas=0
docker exec cka-fix-control-plane sh -c 'sed -i "s#- kube-scheduler\$#- kube-schedular#" /etc/kubernetes/manifests/kube-scheduler.yaml; sed -i "s#--etcd-servers=https://127.0.0.1:2379#--etcd-servers=https://127.0.0.1:2378#" /etc/kubernetes/manifests/kube-apiserver.yaml'
