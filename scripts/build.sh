#!/usr/bin/env bash
set -euo pipefail
rm -rf dist
mkdir -p dist/server dist/.openai
cp worker/index.js dist/server/index.js
cp worker/backend.js dist/server/backend.js
cp .openai/hosting.json dist/.openai/hosting.json
