# Repair a control plane: one answer

```bash
kubectl config use-context kind-cka-fix
N=cka-fix-control-plane
docker exec $N crictl ps -a
docker exec $N sh -c 'tail -n 5 /var/log/pods/kube-system_kube-apiserver-*/kube-apiserver/*.log'
docker exec $N grep -n etcd-servers /etc/kubernetes/manifests/kube-apiserver.yaml
docker exec $N grep -n listen-client-urls /etc/kubernetes/manifests/etcd.yaml
docker exec $N sed -i 's#127.0.0.1:2378#127.0.0.1:2379#' /etc/kubernetes/manifests/kube-apiserver.yaml
until kubectl get --raw /readyz >/dev/null 2>&1; do sleep 3; done
kubectl scale deploy probe --replicas=2
kubectl -n kube-system get pods
docker exec $N grep -n -A2 command /etc/kubernetes/manifests/kube-scheduler.yaml
docker exec $N sed -i 's#kube-schedular#kube-scheduler#' /etc/kubernetes/manifests/kube-scheduler.yaml
kubectl wait deploy probe --for=condition=Available --timeout=150s
kubectl config use-context kind-cka
```
With the API down, work on the node: `crictl ps -a`, then the logs in `/var/log/pods`. The API server pointed at port 2378, and etcd listens on 2379. After that the Pods stay `Pending` with no events, which points at the scheduler: its command had a typing error. The kubelet picks up a changed file in `/etc/kubernetes/manifests` by itself, so wait for it.
