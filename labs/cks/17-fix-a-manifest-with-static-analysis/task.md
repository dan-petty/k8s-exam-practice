# Fix a manifest with static analysis

`~/exam-lab/cks/worker.yaml` describes a risky Pod. Write a safer version to `~/exam-lab/cks/worker-fixed.yaml`. Keep the name, the image and the command. Kubesec must report a score of at least 8 with no critical findings. Don't create the Pod.

Scan with `docker run --rm -i kubesec/kubesec:v2.15.0 scan /dev/stdin < worker.yaml`.

## A quick look at the result

```bash
docker run --rm -i kubesec/kubesec:v2.15.0 scan /dev/stdin < ~/exam-lab/cks/worker-fixed.yaml | grep '"score"' | head -1
```
