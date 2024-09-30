## Install baedeker

```bash
git clone https://github.com/UniqueNetwork/baedeker.git && cd baedeker
cargo build --release
sudo cp ./target/release/baedeker /usr/local/bin
sudo chmod +x /usr/local/bin/baedeker
```

## Collect Finney state

```bash
rm ./.bdk-env/specs/subtensor.json
./up.sh ./forkless-data.jsonnet --tla-str=forked_spec=subtensor --tla-str=fork_source=wss://entrypoint-finney.opentensor.ai
```

## Run local devnet with collected state

1. Checkout subtensor in `../subtensor` directory and build. It's important to match checkout commit to current Finney runtime version as close as possible.

2. Execute in this directory:

```bash
./localnet-baedeker.sh
```
