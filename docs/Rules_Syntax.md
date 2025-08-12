# Rules Syntax

## General Structure
```nft
table inet filter {
  chain input {
    type filter hook input priority 0; policy accept;
    # match → verdict
    tcp dport 22 accept
  }
}
```

## Common Examples
- Allow a specific port:
  ```nft
  tcp dport 22 accept
  ```
- Drop a group of ports:
  ```nft
  tcp dport {23,25,3389} drop
  ```
- Match by source address:
  ```nft
  ip saddr 192.0.2.0/24 tcp dport 22 accept
  ```
- Using comments:
  ```nft
  tcp dport 22 counter accept comment "SSH open"
  ```
