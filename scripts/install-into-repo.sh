#!/usr/bin/env bash
# Install build-app-with-cursor into a consumer repo by linking package paths
# to the consumer root so agent/docs paths (_agents/, plans/, etc.) keep working.
#
# Usage (from consumer repo root):
#   ./vendor/build-app-with-cursor/scripts/install-into-repo.sh
#   ./vendor/build-app-with-cursor/scripts/install-into-repo.sh path/to/submodule
#
# Environment:
#   FORCE_COPY=1  — copy directories/files instead of symlinking (Windows fallback)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEFAULT_PACKAGE_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
PACKAGE_ROOT="$(cd "${1:-$DEFAULT_PACKAGE_ROOT}" && pwd)"

# Consumer root: git top-level if available, else cwd
if CONSUMER_ROOT="$(git rev-parse --show-toplevel 2>/dev/null)"; then
  :
else
  CONSUMER_ROOT="$(pwd)"
fi

FORCE_COPY="${FORCE_COPY:-0}"

die() {
  echo "error: $*" >&2
  exit 1
}

info() {
  echo "→ $*"
}

warn() {
  echo "warning: $*" >&2
}

require_package_layout() {
  local dir
  for dir in _agents plans _templates; do
    [[ -d "${PACKAGE_ROOT}/${dir}" ]] || die "package missing ${dir}/ at ${PACKAGE_ROOT}"
  done
  [[ -f "${PACKAGE_ROOT}/.cursorrules" ]] || die "package missing .cursorrules at ${PACKAGE_ROOT}"
}

link_or_copy() {
  local name="$1"
  local source="${PACKAGE_ROOT}/${name}"
  local target="${CONSUMER_ROOT}/${name}"
  local rel

  # Relative path from consumer root to package entry (portable symlinks)
  rel="$(python3 -c "import os.path; print(os.path.relpath('${source}', '${CONSUMER_ROOT}'))" 2>/dev/null \
    || realpath --relative-to="${CONSUMER_ROOT}" "${source}" 2>/dev/null \
    || echo "${source}")"

  if [[ -L "${target}" ]]; then
    local current
    current="$(readlink "${target}")"
    if [[ "${current}" == "${rel}" ]] || [[ "$(cd "$(dirname "${target}")" && cd "${current}" && pwd)" == "$(cd "${source}" && pwd 2>/dev/null || true)" ]]; then
      info "${name}: already linked → ${current}"
      return 0
    fi
    warn "${name}: replacing existing symlink (${current})"
    rm "${target}"
  elif [[ -e "${target}" ]]; then
    if [[ "${name}" == ".cursorrules" ]]; then
      warn ".cursorrules already exists at consumer root; leaving it unchanged."
      warn "Merge rules from ${source} into your root .cursorrules if needed."
      return 0
    fi
    die "${name} already exists at ${target} and is not a symlink. Remove or rename it, then re-run."
  fi

  if [[ "${FORCE_COPY}" == "1" ]]; then
    if [[ -d "${source}" ]]; then
      cp -R "${source}" "${target}"
    else
      cp "${source}" "${target}"
    fi
    info "${name}: copied from ${source}"
    return 0
  fi

  if ln -s "${rel}" "${target}" 2>/dev/null; then
    info "${name}: linked → ${rel}"
  else
    warn "symlink failed for ${name}; retry with FORCE_COPY=1 (copy fallback)."
    die "could not create symlink for ${name}"
  fi
}

ensure_outputs() {
  local outputs="${CONSUMER_ROOT}/outputs"
  local gitignore="${CONSUMER_ROOT}/.gitignore"

  mkdir -p "${outputs}"
  info "outputs/: ensured local directory at ${outputs}"

  if [[ -f "${gitignore}" ]]; then
    if ! grep -qxF 'outputs/' "${gitignore}" 2>/dev/null && ! grep -qxF '/outputs/' "${gitignore}" 2>/dev/null; then
      printf '\n# Agent outputs (local; do not commit)\noutputs/\n' >> "${gitignore}"
      info ".gitignore: appended outputs/"
    fi
  else
    printf '# Agent outputs (local; do not commit)\noutputs/\n' > "${gitignore}"
    info ".gitignore: created with outputs/"
  fi
}

main() {
  require_package_layout
  info "package:  ${PACKAGE_ROOT}"
  info "consumer: ${CONSUMER_ROOT}"

  link_or_copy "_agents"
  link_or_copy "plans"
  link_or_copy "_templates"
  link_or_copy ".cursorrules"
  ensure_outputs

  echo
  echo "Install complete. Open the consumer repo in Cursor and start with:"
  echo "  Start new project"
  echo "See CONSUMING.md for pin/update instructions."
}

main "$@"
