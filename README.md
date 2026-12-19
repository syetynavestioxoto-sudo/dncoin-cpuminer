# DNCoin CPU Miner

A fast kHeavyHash CPU miner for DNCoin (`DNC`) testnets and development networks.

DNCoin uses kHeavyHash PoW. This miner is intended for testnet, devnet and
bootstrap mining — it is not competitive with ASICs on a mature mainnet.

Originally based on [kaspanet/cpuminer](https://github.com/kaspanet/cpuminer),
which itself derives from `elichai/kaspa-miner`.

## Build

```bash
cargo build --release
```

Or install from this fork:

```bash
cargo install --git https://github.com/syetynavestioxoto-sudo/dncoin-cpuminer.git
```

## Usage

You need a running DNCoin node with gRPC enabled and a `dnc:` mining address.

```
Usage: dncoin-miner [OPTIONS] --mining-address <MINING_ADDRESS>

Options:
  -a, --mining-address <MINING_ADDRESS>   DNCoin address for the reward
  -s, --dncoin-address <ADDRESS>          Node IP [default: 127.0.0.1]
  -p, --port <PORT>                       gRPC port [default: mainnet 26110, testnet 26210]
      --testnet                           Use testnet
  -t, --threads <N>                       Miner threads
      --mine-when-not-synced              Mine while node is syncing
```

Example:

```bash
./target/release/dncoin-miner -p 26110 -a dnc:<your-address>
```

## Docker

```bash
docker build -t dncoin-cpuminer .
docker run --rm dncoin-cpuminer -p 26110 -a dnc:<your-address>
```
