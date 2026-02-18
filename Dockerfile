# Stage 1: Build
FROM golang:1.23-alpine AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o server ./cmd/fido2-api/

# Stage 2: Minimal runtime image
FROM alpine:3.21
WORKDIR /app
COPY --from=builder /app/server .
COPY web/ ./web/
ENV STATIC_DIR=/app/web
EXPOSE 8080
CMD ["./server"]
