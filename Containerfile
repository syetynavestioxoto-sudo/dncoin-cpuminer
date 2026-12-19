FROM rust:1.97-bookworm AS builder
RUN apt-get update && apt-get install -y --no-install-recommends \
    clang cmake protobuf-compiler pkg-config libssl-dev \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src
COPY . .
RUN cargo build --release --bin dncoin-miner

FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates libssl3 \
    && rm -rf /var/lib/apt/lists/*
COPY --from=builder /src/target/release/dncoin-miner /usr/local/bin/dncoin-miner
RUN useradd -m -u 1000 dncoin
USER dncoin
ENTRYPOINT ["dncoin-miner"]
CMD ["-s", "dncoin-node", "-p", "26110", "-a", "dnc:qp0l70zd5x85ttwd6jv7g3s3a8llzj96d8dncn4zmhv4tlzx5k2jyesalxw2g", "--mine-when-not-synced"]
