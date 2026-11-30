#!/bin/bash

set -eu

script_dir="$(dirname "$(readlink -f "$BASH_SOURCE")")"
cd "$script_dir/.."

. "$script_dir/env-4.sh"
export RUST_BACKTRACE=full

exec cargo test -vv --all-targets --workspace "$@"
