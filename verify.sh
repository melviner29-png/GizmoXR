#!/usr/bin/env bash
# Offline Git for Windows or Unix. Only writes a temporary Git index.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
check() {
  local name=$1 repo=$2 base
  base=$(tr -d '\r\n' < "$here/$name-base.txt")
  [[ "$base" =~ ^[0-9a-f]{40}$ ]] || exit 1
  export GIT_INDEX_FILE="$tmp/$name.index"
  git -C "$repo" cat-file -e "$base^{commit}"
  git -C "$repo" read-tree "$base"
  git -C "$repo" apply --cached --check --whitespace=nowarn "$here/$name.patch"
  echo "$name patch applies to $base"
}
cd "$here"
sha256sum -c SHA256SUMS
check Xbox "${1:?Provide absolute Xbox and Quest checkout paths}"
check Quest "${2:?Missing Quest checkout path}"
