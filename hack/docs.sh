#!/usr/bin/env bash
set -euo pipefail

readme_path="./README.md"
find ./.github/workflows -maxdepth 1 -name '*.yaml' ! -name '_*' -print0 | while read -r -d $'\0' file; do
  name="$(basename "${file}" .yaml)"

  docs_file="$(mktemp)"
  actdocs generate --omit "${file}" >"${docs_file}"
  sed -i 's/## /### /g' "${docs_file}"

  sed -i -e "/actdocs:start:${name}/,/actdocs:end:${name}/c\<!-- actdocs:start:${name} -->\n\n<!-- actdocs:end:${name} -->" "${readme_path}"
  sed -i "/actdocs:start:${name}/r ${docs_file}" "${readme_path}"
  rm -f "${docs_file}"
done
