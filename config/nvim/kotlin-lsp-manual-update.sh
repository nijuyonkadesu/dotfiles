
#!/usr/bin/env bash
set -euo pipefail

VER=$(curl -fsSL https://api.github.com/repos/Kotlin/kotlin-lsp/releases/latest \
  | jq -er '.tag_name | sub("^kotlin-lsp/v"; "")')

echo "Installing Kotlin LSP $VER"

case "$(uname -m)" in
  x86_64) SUFFIX="" ;;
  aarch64) SUFFIX="-aarch64" ;;
  *) echo "Unsupported CPU architecture"; exit 1 ;;
esac

BASE="$HOME/.local/opt/kotlin-lsp"
DEST="$BASE/current"

mkdir -p "$BASE"
TMP=$(mktemp -d "$BASE/.install.XXXXXX")
trap 'rm -rf "$TMP"' EXIT

curl -fL --retry 3 \
  "https://download.jetbrains.com/language-server/kotlin-server/$VER/kotlin-server-$VER$SUFFIX.tar.gz" \
  -o "$TMP/server.tar.gz"

tar -xzf "$TMP/server.tar.gz" \
  -C "$TMP" --strip-components=1

rm "$TMP/server.tar.gz"
chmod +x "$TMP/bin/intellij-server"

# Replace old installation only after successful extraction
rm -rf "$DEST"
mv "$TMP" "$DEST"

echo "Kotlin LSP $VER installed at $DEST"
