FROM rust:1.75 as builder
WORKDIR /usr/src/app
COPY . .
RUN cargo build --release

FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y libssl-dev ca-certificates sqlite3 && rm -rf /var/lib/apt/lists/*
COPY --from=builder /usr/src/app/target/release/ufone_telegram_bot /usr/local/bin/ufone_telegram_bot
CMD ["ufone_telegram_bot"]
