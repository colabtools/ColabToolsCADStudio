#!/bin/bash
# The web CAD view's build of Open CAD Studio (fast-views plan §2b): our fork at
# one commit, built small for viewing in the portal.
#   - English screen text only (the 22 other languages are 15 MB of the program);
#   - fat LTO, one codegen unit and wasm-opt on both programs (the app and its
#     file-reading worker), at CAD_WEB_OPT: 3 (default, fastest reading) or z
#     (smallest; on DR-101A it read the drawing about 4 s slower).
# Same script on colab-ci-box and in CodeBuild (cad-web-build).
#
#   build.sh <fork checkout> <out dir> <public url, e.g. /cad-studio/4f0398c15c87-en/app/>
set -euo pipefail
SRC=$1
OUT=$2
PUBLIC_URL=$3
# A fixed work folder (CAD_WEB_WORK) keeps the compile cache valid between runs:
# cargo's cache names the source folder, so a new temporary folder each run breaks it.
if [ -n "${CAD_WEB_WORK:-}" ]; then WORK=$CAD_WEB_WORK; mkdir -p "$WORK"; else WORK=$(mktemp -d); trap 'rm -rf "$WORK"' EXIT; fi
rsync -a --delete --exclude '/target*' --exclude '/dist*' --exclude /.git "$SRC/" "$WORK/src/"
cd "$WORK/src"
find locales -mindepth 1 -maxdepth 1 -type d ! -name en-US -exec rm -rf {} +
OPT=${CAD_WEB_OPT:-3}
sed -i "s|<link data-trunk rel=\"rust\" data-bin=\"OpenCADStudio\" />|<link data-trunk rel=\"rust\" data-bin=\"OpenCADStudio\" data-wasm-opt=\"$OPT\" />|" web-app.html
grep -q "data-wasm-opt=\"$OPT\"" web-app.html || { echo "web-app.html: the rust link changed; update build.sh"; exit 1; }
export CARGO_TARGET_DIR=${CAD_WEB_TARGET_DIR:-$WORK/target}
export CARGO_PROFILE_RELEASE_LTO=fat CARGO_PROFILE_RELEASE_CODEGEN_UNITS=1 CARGO_PROFILE_RELEASE_OPT_LEVEL=$OPT
trunk build --release --dist "$WORK/dist" --public-url "$PUBLIC_URL"
WASM_OPT=$(ls -d "$HOME"/.cache/trunk/wasm-opt-*/bin/wasm-opt 2>/dev/null | head -1 || true)
WASM_OPT=${WASM_OPT:-$(command -v wasm-opt)}
W="$WORK/dist/worker_pkg/ocs_web_worker_bg.wasm"
"$WASM_OPT" "-O$OPT" --strip-debug "$W" -o "$W.opt" && mv "$W.opt" "$W"
rm -rf "$OUT" && mkdir -p "$(dirname "$OUT")" && cp -r "$WORK/dist" "$OUT"
ls -la "$OUT"/*.wasm "$OUT"/worker_pkg/*.wasm
