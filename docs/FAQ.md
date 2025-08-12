# Frequently Asked Questions (FAQ)

**Q: Can I keep SSH open to everyone?**  
A: Yes, but it's recommended to use keys only + Fail2Ban.

**Q: Do I need IPv6?**  
A: If you don't use it, it's fine. nftables supports it easily if needed.

**Q: Can I mix iptables with nftables?**  
A: Not recommended; use nftables alone to avoid conflicts.

**Q: How do I perform a rollback?**  
A: Keep a previous ruleset file:
```bash
sudo nft list ruleset > /root/backup.nft
# To restore:
sudo nft -f /root/backup.nft
```
