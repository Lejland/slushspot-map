#!/usr/bin/env bash
# Run inside a Debian/Ubuntu Proxmox LXC after copying this repository there.
set -Eeuo pipefail
if [ "${EUID}" -ne 0 ]; then
  echo "Run this script as root inside the LXC container." >&2
  exit 1
fi
apt-get update
apt-get install -y ca-certificates curl docker.io
if docker compose version >/dev/null 2>&1; then
  compose_cmd=(docker compose)
else
  apt-get install -y docker-compose
  compose_cmd=(docker-compose)
fi
systemctl enable --now docker
cd "$(cd "$(dirname "$0")/.." && pwd)"
"${compose_cmd[@]}" up --build -d
"${compose_cmd[@]}" ps
echo
echo "SlushSpot is listening on port 3000. Point your reverse proxy to http://<LXC-IP>:3000."
echo "After HTTPS is active, use https://your-domain in the browser so session cookies remain secure."
