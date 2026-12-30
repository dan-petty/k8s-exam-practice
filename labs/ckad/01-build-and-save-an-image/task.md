# Build and save an image

`~/exam-lab/ckad/greeter` has a script and a Dockerfile that doesn't work yet.
1. Fix the Dockerfile so that the script runs. Don't change the script. It reads the variables `GREETER_ENV` and `GREETER_VERSION`.
2. Set `GREETER_ENV` to `lab` in the image. Take `GREETER_VERSION` from a build argument named `VERSION`.
3. Build it as `greeter:2.0` with the version `2.0`, and save the image to `~/exam-lab/ckad/greeter.tar`.

## A quick look at the result

```bash
docker run --rm greeter:2.0
```
