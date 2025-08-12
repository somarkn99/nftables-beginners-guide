#!/usr/bin/env bash
# Update Cloudflare IP ranges into nftables sets (cloudflare4/cloudflare6)
# Usage: sudo ./update-cloudflare-sets.sh

set -euo pipefail

CF4_URL="https://www.cloudflare.com/ips-v4"
CF6_URL="https://www.cloudflare.com/ips-v6"

TMP4=$(mktemp)
TMP6=$(mktemp)

curl -fsSL "$CF4_URL" > "$TMP4"
curl -fsSL "$CF6_URL" > "$TMP6"

echo "[i] Updating nftables sets…"
# Ensure sets exist
sudo nft list set inet filter cloudflare4 >/dev/null 2>&1 || sudo nft add set inet filter cloudflare4 { type ipv4_addr; flags interval; }
sudo nft list set inet filter cloudflare6 >/dev/null 2>&1 || sudo nft add set inet filter cloudflare6 { type ipv6_addr; flags interval; }

# Flush & re-add
sudo nft flush set inet filter cloudflare4 || true
sudo nft flush set inet filter cloudflare6 || true

# Build element lists
CF4_ELEMENTS=$(sed 's/$/, /' "$TMP4" | tr -d '\n' | sed 's/, $//')
CF6_ELEMENTS=$(sed 's/$/, /' "$TMP6" | tr -d '\n' | sed 's/, $//')

sudo nft add element inet filter cloudflare4 { $CF4_ELEMENTS }
sudo nft add element inet filter cloudflare6 { $CF6_ELEMENTS }

echo "[✓] Done."
rm -f "$TMP4" "$TMP6"
