# shellcheck shell=bash
# `./lab down` leaves the image that you built, and an old one would solve the lab.
docker image rm -f greeter:2.0 >/dev/null 2>&1
