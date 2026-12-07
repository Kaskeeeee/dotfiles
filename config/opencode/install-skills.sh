#!/usr/bin/env bash
set -euo pipefail

# Install reviewed third-party skills globally for OpenCode.
npx skills add mattpocock/skills \
  --skill grill-with-docs \
  --skill grilling \
  --skill domain-modeling \
  --skill tdd \
  --skill diagnosing-bugs \
  -g -a opencode -y

npx skills add obra/superpowers \
  --skill verification-before-completion \
  -g -a opencode -y

# Optional: Graphify is a CLI with an OpenCode skill, not an npx-skills package.
# Install its skill globally, without enabling project-wide graph-first rules.
# Set INSTALL_GRAPHIFY=0 to skip it.
if [[ "${INSTALL_GRAPHIFY:-1}" == "1" ]]; then
  if ! command -v uv >/dev/null 2>&1; then
    echo "Graphify requires uv. On macOS: brew install uv" >&2
    exit 1
  fi

  uv tool install --python 3.12 graphifyy
  "$(uv tool dir --bin)/graphify" install --platform opencode
fi

npx skills list -g -a opencode
