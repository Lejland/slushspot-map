#!/usr/bin/env sh
set -eu
mkdir -p /app/.wrangler/state
# The migration is idempotent, so startup safely initializes a new volume.
./node_modules/.bin/wrangler d1 execute DB --local --persist-to /app/.wrangler/state --file /app/drizzle/0000_slushspot.sql >/dev/null
exec ./node_modules/.bin/wrangler dev worker/index.js --local --persist-to /app/.wrangler/state --ip 0.0.0.0 --port "${PORT:-3000}"
