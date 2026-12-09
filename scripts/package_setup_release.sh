#!/usr/bin/env bash
# Package the Resident Evil 2 set (Leon on disc 1, Claire on disc 2) as ONE
# setup zip with the shared psxrecomp packager's --set mode.
#
# Usage:
#   scripts/package_setup_release.sh <build-dir> <artifact-tag> [recompiler-build-dir]
#
# Writes: dist/resident-evil-2-<VERSION>-<artifact-tag>.zip
# The root holds set.toml, the set's setup host (program_set.py init-host) and
# the release files; each program's project, mods catalog included, travels in
# programs/<program>/.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BUILD_DIR="${1:-}"
ARTIFACT_TAG="${2:-}"
RECOMPILER_BUILD="${3:-build-recompiler}"

if [[ -z "${BUILD_DIR}" || -z "${ARTIFACT_TAG}" ]]; then
  echo "usage: $0 <build-dir> <artifact-tag> [recompiler-build-dir]" >&2
  exit 2
fi

PACKAGER="${ROOT}/psxrecomp/tools/package_setup_host.sh"
if [[ ! -f "${PACKAGER}" ]]; then
  echo "error: missing ${PACKAGER} (psxrecomp submodule)" >&2
  exit 1
fi

cd "${ROOT}"
exec bash "${PACKAGER}" \
  --root "${ROOT}" \
  --build-dir "${BUILD_DIR}" \
  --artifact "${ARTIFACT_TAG}" \
  --zip-prefix resident-evil-2 \
  --exe-name Resident_Evil_2 \
  --omit-openbios \
  --display-name "Resident Evil 2" \
  --recompiler-build "${RECOMPILER_BUILD}" \
  --version-env RELEASE_VERSION \
  --disc-hint "Resident Evil 2 (USA Dual Shock) owned discs 1 and 2" \
  --bios-hint "your own SCPH-1001 (USA) BIOS dump (524288 bytes; SHA-256 71af94d1e47a68c11e8fdb9f8368040601514a42a5a399cda48c7d3bff1e99d3)" \
  --set set.toml \
  --project-file set.toml \
  --project-file CMakeLists.txt \
  --project-file codegen_setup.c \
  --project-file codegen_setup.h \
  --project-file VERSION \
  --project-file README.md \
  --project-file LICENSE \
  --project-file THIRD_PARTY_NOTICES.md \
  --project-file project-manifest.toml \
  --project-file framework_pins.txt \
  --project-dir programs/leon \
  --project-dir programs/claire
