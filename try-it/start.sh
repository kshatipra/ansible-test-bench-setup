#!/usr/bin/env bash
# Starts two containers that act as test benches. The key is made here and only works for them.
set -euo pipefail
cd "$(dirname "$0")"
[ -f key ] || ssh-keygen -q -t ed25519 -N "" -C "test bench containers" -f key
docker build --quiet --tag test-bench .
./stop.sh
docker run --detach --name bench-1 --hostname bench-1 --publish 127.0.0.1:2201:22 test-bench
docker run --detach --name bench-2 --hostname bench-2 --publish 127.0.0.1:2202:22 test-bench
