#!/bin/sh

set -e

BDK_DIR=$(dirname $(readlink -f "$0"))

[ -z "$RUST_LOG" ] && export RUST_LOG=info
[ -z "$CHAINQL_WORKERS" ] && export CHAINQL_WORKERS=2
[ -z "$CHAINQL_KEYS_CHUNK_SIZE" ] && export CHAINQL_KEYS_CHUNK_SIZE=20000

echo "Prepare chain spec with workers = $CHAINQL_WORKERS, keys chunk size = $CHAINQL_KEYS_CHUNK_SIZE and log level = $RUST_LOG"
./baedeker --spec=docker -J$BDK_DIR/vendor/ --generator=docker_compose=$BDK_DIR/.bdk-env --generator=docker_compose_discover=$BDK_DIR/.bdk-env/discover.env --secret=file=$BDK_DIR/.bdk-env/secret  --tla-str=relay_spec=rococo-local --input-modules='lib:baedeker-library/ops/nginx.libsonnet' --input-modules='lib:baedeker-library/ops/devtools.libsonnet' --tla-str=repoDir=$(realpath $BDK_DIR/..) $@ $BDK_DIR/rewrites.jsonnet

# Disable docker compose
# cd $BDK_DIR/.bdk-env
# docker compose up -d --wait --remove-orphans
