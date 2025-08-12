# Working with Docker / Kubernetes

- Docker publishes ports on the **host**; nftables rules on the `hook input` apply to them.
- Do not put a chain on `forward` unless you actually need internal forwarding.
- Always check:
  ```bash
  sudo nft list ruleset
  sudo ss -tulpn | grep -E ':(80|443|22)'
  ```

## Tip
Keep your rules in a single main file and use `include` for service-specific partial files (easier management in DevOps).