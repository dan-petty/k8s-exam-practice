# shellcheck shell=bash
S=system:serviceaccount:ci:deploy-bot
ok "can create Deployments in ci" yes_can $S create deployments.apps -n ci
ok "can patch Deployments in ci" yes_can $S patch deployments.apps -n ci
ok "can list Nodes" yes_can $S list nodes
guard "can't delete Deployments" no_can $S delete deployments.apps -n ci
guard "can't create Deployments elsewhere" no_can $S create deployments.apps -n web
guard "can't read Secrets" no_can $S get secrets -n ci
