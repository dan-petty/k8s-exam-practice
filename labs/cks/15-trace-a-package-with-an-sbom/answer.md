# Trace a package with an SBOM: one answer

```bash
cd ~/exam-lab/cks
trivy() { docker run --rm aquasec/trivy:0.77.0 "$@"; }
trivy image -q --format spdx-json nginx:1.28-alpine > nginx.spdx.json
: > affected.txt
for i in nginx:1.28-alpine busybox:1.37 alpine:3.22; do
  trivy image -q --format spdx-json $i | grep -q '"libcrypto3"' && echo $i >> affected.txt
done
cat affected.txt
```
Trivy's own page shows this command with the Docker socket. Leave it out: a container that has the socket controls your computer, and Trivy reads a public image from the registry without it.

With `bom` it is `bom generate --image nginx:1.28-alpine --format json --output nginx.spdx.json`. The exam lets you open the `bom` documentation, so learn that command too.
