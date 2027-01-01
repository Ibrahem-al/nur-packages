#!/usr/bin/env bash
# test.sh FOLDER: start the loadcap in FOLDER with its own port and data, run a job through it, stop it.
# The job must get the PATH and the Python of the user, not those of the package.
set -euo pipefail
bin=$(cd "$1" && pwd)
export LOADCAP_PORT=${LOADCAP_PORT:-7990}
LOADCAP_HOME=$(mktemp -d); export LOADCAP_HOME
trap '"$bin/loadcap" shutdown || true' EXIT
"$bin/loadcap" --version
"$bin/loadcap" start
"$bin/loadcap" status
curl -fsS "http://127.0.0.1:$LOADCAP_PORT/" | grep -i '<title>'
"$bin/loadcap" run --cpu 1 --ram 0.5 -- sh -c 'command -v python3; echo "user site: ${PYTHONNOUSERSITE-kept}"' 2>&1 | tee "$LOADCAP_HOME/out"
grep -Fx "$(command -v python3)" "$LOADCAP_HOME/out"
grep -Fx "user site: ${PYTHONNOUSERSITE-kept}" "$LOADCAP_HOME/out"
if grep -E "coordinator unavailable|the queue can't be reached" "$LOADCAP_HOME/out"; then exit 1; fi
