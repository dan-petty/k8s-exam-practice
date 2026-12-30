# shellcheck shell=bash
ok "message saved" grep -q 'FATAL: DB_HOST is empty' "$LAB/crash.txt"
ok "Pod is ready" retry 40 sh -c "[ \"\$(kubectl --context kind-ckad -n broken get deploy importer -o jsonpath='{.status.readyReplicas}/{.status.replicas}')\" = 1/1 ]"
ok "value comes from the ConfigMap" is "$(kj -n broken get deploy importer -o jsonpath='{.spec.template.spec.containers[0].env[?(@.name=="DB_HOST")].valueFrom.configMapKeyRef.key}')" db.host
guard "ConfigMap is unchanged" is "$(kj -n broken get cm app -o jsonpath='{.data.db\.host}{.data.db_host}')" db.internal
