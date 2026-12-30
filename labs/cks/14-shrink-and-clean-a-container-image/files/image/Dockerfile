FROM golang:1.25-alpine
ENV API_TOKEN=lab-token-123
WORKDIR /src
COPY . .
RUN apk add --no-cache curl bash || true
RUN CGO_ENABLED=0 go build -o /usr/local/bin/status main.go
CMD ["/usr/local/bin/status"]
