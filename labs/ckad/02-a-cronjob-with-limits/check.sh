# shellcheck shell=bash
J="$(kj -n reports get cronjob digest -o jsonpath='{.spec.schedule}|{.spec.concurrencyPolicy}|{.spec.successfulJobsHistoryLimit}|{.spec.failedJobsHistoryLimit}|{.spec.jobTemplate.spec.activeDeadlineSeconds}|{.spec.jobTemplate.spec.backoffLimit}')"
ok "schedule, skipping, history and limits" is "$J" "*/15 * * * *|Forbid|2|1|30|1"
ok "digest-now finished" retry 40 sh -c "[ \"\$(kubectl --context kind-ckad -n reports get job digest-now -o jsonpath='{.status.succeeded}')\" = 1 ]"
ok "digest-now came from the CronJob" is "$(kj -n reports get job digest-now -o jsonpath='{.metadata.ownerReferences[0].name}')" digest
