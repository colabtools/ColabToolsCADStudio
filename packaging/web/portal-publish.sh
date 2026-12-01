#!/bin/bash
# Publish one web CAD build to the portal's bucket under /cad-studio/<version>/app/
# (fast-views plan §2b, plan decision D-W7: each version in its own folder,
# never overwritten, so open pages keep working).
#   - .wasm files are sent brotli-packed (Content-Encoding: br);
#   - index.html is never cached; everything else is kept for a year.
#
#   publish.sh <dist dir> <bucket> <version, e.g. 4f0398c15c87-en>
set -euo pipefail
DIST=$1
BUCKET=$2
VERSION=$3
PREFIX="cad-studio/$VERSION/app"
if aws s3api head-object --bucket "$BUCKET" --key "$PREFIX/index.html" >/dev/null 2>&1; then
  echo "s3://$BUCKET/$PREFIX is already published; a version is never overwritten"
  exit 0
fi
IMMUTABLE="public, max-age=31536000, immutable"
aws s3 sync "$DIST" "s3://$BUCKET/$PREFIX" --exclude '*.wasm' --exclude index.html --cache-control "$IMMUTABLE" --no-progress
find "$DIST" -name '*.wasm' | while read -r f; do
  rel=${f#"$DIST"/}
  brotli -q 11 -c "$f" > "$f.br"
  aws s3 cp "$f.br" "s3://$BUCKET/$PREFIX/$rel" --content-type application/wasm --content-encoding br --cache-control "$IMMUTABLE" --no-progress
  rm -f "$f.br"
done
# Last, so a half-published version is never opened.
aws s3 cp "$DIST/index.html" "s3://$BUCKET/$PREFIX/index.html" --content-type text/html --cache-control "no-cache" --no-progress
echo "published s3://$BUCKET/$PREFIX"
