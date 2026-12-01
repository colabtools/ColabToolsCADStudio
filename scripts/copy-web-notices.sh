#!/bin/sh
# Ship the licence and notices with the web build (GPL-3.0 §4–§6): the app's
# About box and Options link to these files next to index.html.
set -eu
staging=$(printf '%s\n' "${TRUNK_STAGING_DIR:?}" | sed 's|^\\\\?\\||')
cp LICENSE "$staging/LICENSE.txt"
cp NOTICE.md "$staging/NOTICE.txt"
# Name the exact source of this build (GPL-3.0 §6(d): directions to the source
# next to the object code).
rev=${OCS_SOURCE_REV:-$(git rev-parse HEAD 2>/dev/null || true)}
if [ -n "$rev" ]; then
  printf '\n## This build\n\nBuilt from commit %s. Its complete source:\nhttps://github.com/colabtools/ColabToolsCADStudio/tree/%s\n' "$rev" "$rev" >> "$staging/NOTICE.txt"
else
  printf '\n## This build\n\nThe commit is the first 12 characters of the folder this build is served from\n(/cad-studio/<commit>-.../app/). Its source:\nhttps://github.com/colabtools/ColabToolsCADStudio/tree/<commit>\n' >> "$staging/NOTICE.txt"
fi
cp web/third-party-licenses.txt "$staging/third-party-licenses.txt"
