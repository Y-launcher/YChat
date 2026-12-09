#!/usr/bin/env bash
# Decrypts source.tar.enc into ./src for local editing.
# Usage: ENCRYPTION_KEY=... ./scripts/decrypt.sh
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -z "${ENCRYPTION_KEY:-}" ]; then
  echo "Set ENCRYPTION_KEY env var first, e.g.:" >&2
  echo "  export ENCRYPTION_KEY=xxxxxxxx" >&2
  exit 1
fi

rm -rf src
mkdir -p src
openssl enc -d -aes-256-cbc -pbkdf2 -iter 100000 -salt \
  -k "$ENCRYPTION_KEY" \
  -in source.tar.enc \
  -out /tmp/ychat_source.tar
tar -xf /tmp/ychat_source.tar -C src
rm -f /tmp/ychat_source.tar

echo "Decrypted into ./src — edit files there, then run scripts/encrypt.sh when done."
