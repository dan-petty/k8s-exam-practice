# Shrink and clean a container image: one answer

```bash
cd ~/exam-lab/cks/image
cat > Dockerfile <<'D'
FROM golang:1.25-alpine AS build
WORKDIR /src
COPY main.go .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /status main.go

FROM scratch
COPY --from=build /status /status
USER 65532:65532
ENTRYPOINT ["/status"]
D
docker build -q -t status:1 .
docker history status:1
```
The second stage starts empty, so the compiler, the shell and the token never reach the final image. An `ENV` line stays readable in every image built on it, so a later `unset` doesn't help. Pass secrets at run time.
