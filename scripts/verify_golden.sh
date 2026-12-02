#!/usr/bin/env bash
# Fails if golden_v1 changed. Regenerate CHECKSUMS.sha256 only when cutting a new version (golden_v2).
set -euo pipefail
cd "$(dirname "$0")/../data/golden_v1"
if [ ! -f CHECKSUMS.sha256 ]; then echo "No CHECKSUMS.sha256 yet (golden_v1 not frozen)"; exit 0; fi
sha256sum -c CHECKSUMS.sha256
