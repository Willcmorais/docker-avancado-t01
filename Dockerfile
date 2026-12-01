FROM golang@sha256:ecb67f987aa1a57794c91d19ade7ae0209f2f0f5496aaef9e6ae85ddf92d02ab AS completa
WORKDIR /src
COPY main.go .
RUN CGO_ENABLED=0 go build -trimpath -o /api main.go
USER 10001:10001
ENTRYPOINT ["/api"]

FROM scratch AS enxuta
COPY --from=completa /api /api
USER 10001:10001
ENTRYPOINT ["/api"]
