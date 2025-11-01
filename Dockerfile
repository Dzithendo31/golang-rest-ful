# ---- build stage
FROM golang:1.23-alpine AS builder
WORKDIR /app

RUN apk add --no-cache build-base ca-certificates

COPY go.mod go.sum ./
RUN go mod download

COPY . .

# Build static binary
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o /server ./cmd/api

# ---- runtime stage
FROM alpine:3.20
RUN adduser -D -g '' appuser
WORKDIR /home/appuser

ENV GIN_MODE=release
ENV PORT=8080

COPY --from=builder /server /usr/local/bin/server
EXPOSE 8080
USER appuser

CMD ["server"]
