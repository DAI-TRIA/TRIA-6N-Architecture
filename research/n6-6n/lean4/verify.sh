#!/bin/sh
set -eu
cd "$(dirname "$0")"
sha256sum -c SHA256SUMS
python3 generate.py
sha256sum -c SHA256SUMS
lean --version
lake build
