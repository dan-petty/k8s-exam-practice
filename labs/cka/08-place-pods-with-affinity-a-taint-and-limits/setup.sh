# shellcheck shell=bash
q k label node cka-worker disk=ssd --overwrite
q k taint node cka-worker dedicated=batch:PreferNoSchedule --overwrite
