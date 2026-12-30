# shellcheck shell=bash
S=system:serviceaccount:ops:reporter; H=system:serviceaccount:ops:helper
ok "authorization is on (task 7)" is "$(kj auth can-i delete nodes --as=nobody)" no
guard "reporter can list Pods and Deployments in ops" sh -c "[ \"\$(kubectl --context kind-cks auth can-i list pods -n ops --as=$S)\$(kubectl --context kind-cks auth can-i get deployments.apps -n ops --as=$S)\" = yesyes ]"
ok "reporter can't read Secrets" no_can $S get secrets -n ops
ok "reporter can't list Pods elsewhere" no_can $S list pods -n apps
ok "the cluster-wide role is gone" sh -c "kubectl --context kind-cks get --raw /readyz && ! kubectl --context kind-cks get clusterrole reporter"
ok "helper can't exec" no_can $H create pods --subresource=exec -n ops
guard "helper can still create Pods" yes_can $H create pods -n ops
