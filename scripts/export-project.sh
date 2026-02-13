#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIST_DIR="${ROOT_DIR}/dist"
PROJECT_NAME="telecom-lab"
STAMP="$(date +%Y%m%d-%H%M%S)"
ARCHIVE="${DIST_DIR}/${PROJECT_NAME}-${STAMP}.tar.gz"
CHECKSUM_FILE="${ARCHIVE}.sha256"

mkdir -p "${DIST_DIR}"

# Create a clean source bundle without Git metadata and previous build artifacts.
tar \
  --exclude='.git' \
  --exclude='dist' \
  --exclude='*.tar.gz' \
  --exclude='*.sha256' \
  -czf "${ARCHIVE}" \
  -C "${ROOT_DIR}" .

sha256sum "${ARCHIVE}" > "${CHECKSUM_FILE}"

echo "Archive created: ${ARCHIVE}"
echo "SHA256 file: ${CHECKSUM_FILE}"
