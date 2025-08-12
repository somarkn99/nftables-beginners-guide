# (Quickstart)

## Minimal useful ruleset 
```nft
#!/usr/sbin/nft -f
flush ruleset

table inet filter {
  chain input {
    type filter hook input priority 0; policy drop;

    ct state established,related accept
    iif "lo" accept

    # اسمح بـ SSH
    tcp dport 22 accept

    # اسمح بـ HTTP/HTTPS
    tcp dport {80,443} accept
  }
}
```

### Applying it
```bash
sudo nft -c -f quickstart.nft  # syntax check
sudo nft -f quickstart.nft     # apply
sudo nft list ruleset
```

> Note: policy drop means the default action is to reject traffic.
Add only the allow rules you actually need.
