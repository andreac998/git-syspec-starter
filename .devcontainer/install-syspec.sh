#!/usr/bin/env bash
set -euo pipefail

ARCH="$(uname -m)"
case "$ARCH" in
  x86_64)  GOARCH="amd64" ;;
  aarch64|arm64) GOARCH="arm64" ;;
  *) echo "Unsupported architecture: $ARCH" >&2; exit 1 ;;
esac

TAG="$(curl -fsSL https://api.github.com/repos/andreac998/Git-SySpec/releases/latest | grep -oE '"tag_name":\s*"[^"]+"' | head -n1 | cut -d'"' -f4)"
VER="${TAG#v}"
ARCHIVE="git-syspec_${VER}_linux_${GOARCH}.tar.gz"
BASE="https://github.com/andreac998/Git-SySpec/releases/download/${TAG}"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

curl -fsSL "${BASE}/${ARCHIVE}" -o "${TMP}/${ARCHIVE}"
curl -fsSL "${BASE}/SHA256SUMS" -o "${TMP}/SHA256SUMS"
(cd "$TMP" && grep " ${ARCHIVE}$" SHA256SUMS | sha256sum -c -)
tar -xzf "${TMP}/${ARCHIVE}" -C "$TMP"
sudo install -m 0755 "${TMP}/git-syspec" /usr/local/bin/git-syspec

git syspec version --json
echo "git-syspec ${TAG} installed and SHA-256 verified!"
