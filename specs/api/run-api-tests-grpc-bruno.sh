#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
GRPC_HOST="${GRPC_HOST:-localhost:8099}"

echo "Running gRPC Bruno tests against $GRPC_HOST"

FOLDERS=("$@")
if [ ${#FOLDERS[@]} -eq 0 ]; then
  for entry in "$DIR"/bruno-grpc/*/; do
    name="$(basename "$entry")"
    [ "$name" = "environments" ] && continue
    [ "$name" = "proto" ] && continue
    FOLDERS+=("$name")
  done
fi

cd "$DIR/bruno-grpc"

for folder in "${FOLDERS[@]}"; do
  echo ""
  echo "--- bru run $folder ---"
  bru run "$folder" --env local --env-var "grpc_host=$GRPC_HOST"
done
