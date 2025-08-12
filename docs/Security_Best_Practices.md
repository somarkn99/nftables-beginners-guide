# Security Best Practices

- Use `policy drop` where appropriate, and only allow what you need.
- Use **sets** for large IP lists (better performance).
- Enable `log` on sensitive points (SSH/Web) along with `counter`.
- Avoid mixing old firewall tools (legacy iptables) with nftables.
- Always test with `nft -c -f file.nft` before applying.
- Keep a rollback backup:
  ```bash
  sudo nft list ruleset > /root/ruleset.backup.nft
  ```
