# shellcheck shell=bash
ISTIO=1.32.2
load cks istio/pilot:$ISTIO istio/proxyv2:$ISTIO
q k create ns istio-system
if [ -n "${ISTIO_CHARTS:-}" ]; then
  q h install istio-base "$ISTIO_CHARTS/base" -n istio-system
  q h install istiod "$ISTIO_CHARTS/istio-control/istio-discovery" -n istio-system --set global.hub=docker.io/istio --set global.tag=$ISTIO --set pilot.resources.requests.cpu=50m --set pilot.resources.requests.memory=128Mi
else
  R=https://istio-release.storage.googleapis.com/charts
  q h install istio-base base --repo $R --version $ISTIO -n istio-system
  q h install istiod istiod --repo $R --version $ISTIO -n istio-system --set global.hub=docker.io/istio --set pilot.resources.requests.cpu=50m --set pilot.resources.requests.memory=128Mi
fi
