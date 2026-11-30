#!/usr/bin/env bash
# Run inside a Debian/Ubuntu Proxmox LXC after copying this repository there.
set -Eeuo pipefail
if [ "${EUID}" -ne 0 ]; then
  echo "Run this script as root inside the LXC container." >&2
  exit 1
fi
apt-get update
apt-get install -y ca-certificates curl docker.io docker-compose-plugin
systemctl enable --now docker
cd "$(cd "$(dirname "$0")/.." && pwd)"
docker compose up --build -d
docker compose ps
echo
echo "SlushSpot is listening on port 3000. Point your reverse proxy to http://<LXC-IP>:3000."
echo "After HTTPS is active, use https://your-domain in the browser so session cookies remain secure."
