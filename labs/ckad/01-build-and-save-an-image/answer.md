# Build and save an image: one answer

```bash
cd ~/exam-lab/ckad/greeter
cat > Dockerfile <<'D'
FROM busybox:1.37
ARG VERSION
ENV GREETER_ENV=lab GREETER_VERSION=$VERSION
COPY greet.sh /greet.sh
RUN chmod 755 /greet.sh
CMD ["/greet.sh"]
D
docker build -q -t greeter:2.0 --build-arg VERSION=2.0 .
docker save -o ~/exam-lab/ckad/greeter.tar greeter:2.0
docker run --rm greeter:2.0
```
The script wasn't executable. `ARG` exists only while the image is built, so copy it into an `ENV` for the running container. With Podman, the commands are the same.
