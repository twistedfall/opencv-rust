#!/bin/bash

set -eu

script_dir="$(dirname "$(readlink -f "$BASH_SOURCE")")"
cd "$script_dir/.."

. "$script_dir/env-5.sh"
export OPENCV_DISABLE_PROBES=pkg_config
export RUST_BACKTRACE=full

exec cargo test -vv --all-features --all-targets --workspace "$@"
