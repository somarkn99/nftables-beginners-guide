# Recipe: Cloudflare Allowlist for Web Gateways

> The idea: Allow HTTP/HTTPS only if the source is within Cloudflare's IP ranges.

## Example File
See: [`examples/cloudflare-allowlist.nft`](../examples/cloudflare-allowlist.nft)

## Notes
- Update Cloudflare IP ranges regularly. Use the script: [`scripts/update-cloudflare-sets.sh`](../scripts/update-cloudflare-sets.sh)
- In Nginx, enable:
  ```nginx
  real_ip_header CF-Connecting-IP;
  real_ip_recursive on;
  real_ip_from 173.245.48.0/20;
  # ... rest of the ranges
  ```
