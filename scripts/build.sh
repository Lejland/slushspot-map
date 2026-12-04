#!/usr/bin/env bash
set -euo pipefail
rm -rf dist
mkdir -p dist/server dist/.openai
cp worker/index.js dist/server/index.js
cp worker/backend.js dist/server/backend.js
cp worker/stations.js dist/server/stations.js
cp .openai/hosting.json dist/.openai/hosting.json
