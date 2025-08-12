# Migrating from iptables to nftables

## Options
- **nftables native** (recommended): Write rules directly in clean nft syntax.
- **iptables-nft**: Compatibility layer (iptables frontend on nft backend) — useful temporarily.

## Example Mapping
- iptables:
  ```bash
  iptables -A INPUT -p tcp --dport 22 -j ACCEPT
  ```
- nftables:
  ```nft
  tcp dport 22 accept
  ```

Tip: Do not mix traditional iptables with nftables on the same system to avoid conflicts.