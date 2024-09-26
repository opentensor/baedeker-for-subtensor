#!/bin/bash

BUILD_DIRECTORY="../subtensor/target/release/"

# Copy wasm runtime 
# ls -la "${BUILD_DIRECTORY}wbuild/node-subtensor-runtime/"
# mkdir -p ./wasm
# cp "${BUILD_DIRECTORY}wbuild/node-subtensor-runtime/*.wasm" ./wasm

SPEC_PATH="./.bdk-env/specs/subtensor.json"

BIN="${BUILD_DIRECTORY}node-subtensor"

echo "*** Purging previous state..."
$BIN purge-chain -y --base-path /tmp/charlie --chain="$SPEC_PATH" >/dev/null 2>&1
$BIN purge-chain -y --base-path /tmp/bob --chain="$SPEC_PATH" >/dev/null 2>&1
$BIN purge-chain -y --base-path /tmp/alice --chain="$SPEC_PATH" >/dev/null 2>&1
echo "*** Previous chainstate purged"

echo "*** Starting localnet nodes..."
alice_start=(
    "$BIN"
    --base-path /tmp/alice
    --chain="$SPEC_PATH"
    --keystore-path=./.bdk-env/secret/keystore-subtensor-node-alice
    --node-key-file=./.bdk-env/secret/node/subtensor-node-alice
    --port 30334
    --rpc-port 9946
    --validator
    --rpc-cors=all
    --rpc-external
    --unsafe-rpc-external
    --rpc-methods=unsafe
    --allow-private-ipv4
    --discover-local
)

bob_start=(
    "$BIN"
    --base-path /tmp/bob
    --chain="$SPEC_PATH"
    --keystore-path=./.bdk-env/secret/keystore-subtensor-node-bob
    --node-key-file=./.bdk-env/secret/node/subtensor-node-bob
    --port 30335
    --rpc-port 9935
    --validator
    --allow-private-ipv4
    --discover-local
)

charlie_start=(
    "$BIN"
    --base-path /tmp/charlie
    --chain="$SPEC_PATH"
    --keystore-path=./.bdk-env/secret/keystore-subtensor-node-charlie
    --node-key-file=./.bdk-env/secret/node/subtensor-node-charlie
    --port 30336
    --rpc-port 9936
    --validator
    --allow-private-ipv4
    --discover-local
)

(trap 'kill 0' SIGINT; ("${alice_start[@]}" 2>&1) & ("${bob_start[@]}" 2>&1) & ("${charlie_start[@]}" 2>&1))
