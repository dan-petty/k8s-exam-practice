# shellcheck shell=bash
openssl req -x509 -newkey rsa:2048 -nodes -days 30 -subj "/CN=shop.lab.example" -addext "subjectAltName=DNS:shop.lab.example" -keyout "$LAB/shop.key" -out "$LAB/shop.crt" >/dev/null 2>&1
