# The ColabTools portal's web build

The CAD view in the ColabTools construction portal loads this program from
`/cad-studio/<commit12>-en-o<opt>/app/`. It is built and published by the
CodeBuild project `cad-web-build`, with these scripts (copies of
`services/drawing-worker/cad-web/` in ColabTools' serverless-backend-apis):

- `portal-build.sh <checkout> <out> <public url>`: English screen text only,
  fat LTO, one codegen unit, opt-level 3, `wasm-opt -O3` on the app and the
  worker. Needs Rust (wasm32-unknown-unknown), trunk 0.22.2 and
  wasm-bindgen-cli 0.2.108.
- `portal-publish.sh <dist> <bucket> <version>`: uploads one version; `.wasm`
  files brotli-compressed, `index.html` uncached; a version is never
  overwritten.
- `portal-buildspec.yml`: the CodeBuild steps that run the two.

To rebuild the portal's program from this repository at commit `<sha>`:

    bash packaging/web/portal-build.sh . /tmp/cad-web /cad-studio/<sha12>-en-o3/app/
