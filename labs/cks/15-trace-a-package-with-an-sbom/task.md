# Trace a package with an SBOM

A problem was found in the Alpine package `libcrypto3`.
1. Write an SBOM of `nginx:1.28-alpine` in SPDX JSON to `~/exam-lab/cks/nginx.spdx.json`.
2. Check `nginx:1.28-alpine`, `busybox:1.37` and `alpine:3.22`. Write the names of the images that contain the package to `~/exam-lab/cks/affected.txt`, one a line.

Use Trivy (`docker run --rm aquasec/trivy:0.77.0`) or `bom`. Trivy reads the images from the registry, so it needs the internet.

## A quick look at the result

```bash
grep -o '"spdxVersion": *"[^"]*"' ~/exam-lab/cks/nginx.spdx.json; cat ~/exam-lab/cks/affected.txt
```
