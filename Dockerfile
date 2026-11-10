FROM docker.io/library/rust:alpine AS builder
WORKDIR /app
RUN apk add --no-cache musl-dev
COPY . .
RUN cargo build --release

FROM scratch
WORKDIR /app
COPY --from=builder /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/
COPY --from=builder /app/target/release/rusty-moss /app/rusty-moss

USER 10001:10001
EXPOSE 8080
CMD ["/app/rusty-moss"]
