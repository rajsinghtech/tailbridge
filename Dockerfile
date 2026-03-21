FROM --platform=$BUILDPLATFORM golang:1.26-alpine AS builder

ARG TARGETOS
ARG TARGETARCH

WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=${TARGETOS} GOARCH=${TARGETARCH} \
    go build -ldflags "-s -w" -o /tailbridge ./cmd/tailbridge/

FROM alpine:3.21
RUN apk add --no-cache ca-certificates
COPY --from=builder /tailbridge /usr/local/bin/tailbridge
ENV HOME=/tmp/tailbridge
ENTRYPOINT ["/usr/local/bin/tailbridge"]
