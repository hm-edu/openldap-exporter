FROM golang:1.27.5@sha256:4e7a11d248b16260caa034237b6215aeafa85cb8014fd8617b09f3456fd332ad
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . ./

RUN CGO_ENABLED=0 GOOS=linux go build -o openldap-exporter

FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
COPY --from=0 /app/openldap-exporter /usr/local/bin/openldap-exporter