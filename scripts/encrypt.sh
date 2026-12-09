#!/usr/bin/env bash
# Re-encrypts ./src into source.tar.enc for committing.
# Usage: ENCRYPTION_KEY=... ./scripts/encrypt.sh
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -z "${ENCRYPTION_KEY:-}" ]; then
  echo "Set ENCRYPTION_KEY env var first, e.g.:" >&2
  echo "  export ENCRYPTION_KEY=xxxxxxxx" >&2
  exit 1
fi

if [ ! -f src/index.html ]; then
  echo "No ./src/index.html found — run scripts/decrypt.sh first." >&2
  exit 1
fi

(cd src && tar -cf /tmp/ychat_source.tar index.html css js)
openssl enc -aes-256-cbc -pbkdf2 -iter 100000 -salt \
  -k "$ENCRYPTION_KEY" \
  -in /tmp/ychat_source.tar \
  -out source.tar.enc
rm -f /tmp/ychat_source.tar

echo "Re-encrypted -> source.tar.enc. Commit and push this file (do NOT commit ./src)."
