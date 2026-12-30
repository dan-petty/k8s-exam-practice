# Shrink and clean a container image

`~/exam-lab/cks/image` has a Dockerfile for a small web server. Rewrite it so that the image `status:1`:
- is under 20 MB and has no shell or package manager in it
- runs as user 65532
- holds no trace of the API token, in its environment or its history

Build it with `docker build`. Don't change `main.go`.

## A quick look at the result

```bash
docker run --rm -d -p 18080:8080 --name status status:1 && sleep 1 && curl -s localhost:18080; docker rm -f status
```
