# Trace a package with an SBOM

A problem was found in the Alpine package `libcrypto3`.
1. Write an SBOM of `nginx:1.28-alpine` in SPDX JSON to `~/exam-lab/cks/nginx.spdx.json`.
2. Check `nginx:1.28-alpine`, `busybox:1.37` and `alpine:3.22`. Write the names of the images that contain the package to `~/exam-lab/cks/affected.txt`, one a line.

Use Trivy (`docker run --rm -v /var/run/docker.sock:/var/run/docker.sock aquasec/trivy`) or `bom`.

## A quick look at the result

```bash
grep -o '"spdxVersion": *"[^"]*"' ~/exam-lab/cks/nginx.spdx.json; cat ~/exam-lab/cks/affected.txt
```
