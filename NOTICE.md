# ColabTools CAD Studio: notices

ColabTools CAD Studio is a **modified version of Open CAD Studio**
(https://github.com/HakanSeven12/OpenCADStudio).

- Copyright © Hakan Seven and the Open CAD Studio contributors (see the
  upstream project's history for the authors of each part).
- Modifications copyright © 2026 ColabTools.

It is free software: you can redistribute it and/or modify it under the terms
of the **GNU General Public License, version 3** ([LICENSE](LICENSE)). It is
distributed in the hope that it will be useful, but **WITHOUT ANY WARRANTY**;
without even the implied warranty of MERCHANTABILITY or FITNESS FOR A
PARTICULAR PURPOSE. See the GNU General Public License for more details.

Third-party components keep their own licences: see
[THIRD_PARTY.md](THIRD_PARTY.md) and
[web/third-party-licenses.txt](web/third-party-licenses.txt) (every crate,
font, icon set and data file in the web build).

## Source code

The complete source code of every ColabTools build is in this public
repository: https://github.com/colabtools/ColabToolsCADStudio. The app's
About box and Options › General link to the exact commit the running build was
made from (`/tree/<commit>`). The scripts that build and publish the web
build used in the ColabTools portal are in [packaging/web/](packaging/web/).

## Changes made by ColabTools

ColabTools changed this program from Open CAD Studio. Changes, with dates
(each is a pull request in this repository):

- 2026-11-20: synced with upstream Open CAD Studio (#1).
- 2026-11-21: free look-alike fonts for common office font families on native builds (#2).
- 2026-11-22: opens AutoCAD 2007 drawings with gaps in their objects section;
  light greys, ByBlock attributes and Arial text match AutoCAD (#3).
- 2026-11-22: web embed: view-only sessions for the ColabTools portal; no
  outside analytics on the hosted page (#4).
- 2026-11-26: faster dynamic-block lookup in acadrust (#5); view-only embeds
  open clean and fitted (#6).
- 2026-12-01: product name and logo changed to ColabTools CAD Studio; no
  donation prompt, sponsor or community links on the start screen; licence
  notices and a link to this build's source in the app (#7 and later).
- 2026-12-07: the web build draws with WebGPU where the browser has it (WebGL2
  otherwise, or with `?gpu=webgl`), using a patched iced (branch
  iced/webgpu-limits); background and mesh shaders compile on WebGPU; the web
  build hides the MCP switch (#9).
- 2026-12-08: web layout viewports land on whole pixels (the same on WebGL and
  WebGPU); PERF no longer crashes the web build; zoom steps reuse OLE pictures (#10).
- 2026-12-08: web zoom steps redraw OLE pictures and underlays without dropping
  the drawing's caches; layouts are found by name without scanning (#11).

Open CAD Studio is a name of the upstream project; ColabTools CAD Studio is
not endorsed by the upstream authors.
