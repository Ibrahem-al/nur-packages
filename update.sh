#!/usr/bin/env bash
# update.sh VERSION: point the package at another loadcap release, with the checksum of the published file.
set -euo pipefail
cd "$(dirname "$0")"
url=https://github.com/Ibrahem-al/loadcap/releases/download/v$1/loadcap-$1.tar.gz
file=$(mktemp)
curl -fsSL -o "$file" "$url"
hash=sha256-$(openssl dgst -sha256 -binary "$file" | openssl base64 -A)
sed -E -i.old "s#version = \"[^\"]*\"#version = \"$1\"#; s#hash = \"[^\"]*\"#hash = \"$hash\"#" pkgs/loadcap/default.nix
rm "$file" pkgs/loadcap/default.nix.old
git --no-pager diff --stat
