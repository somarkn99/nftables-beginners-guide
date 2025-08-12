# Sets and Their Usage

## Defining a set
```nft
set ssh_allow4 {
  type ipv4_addr
  flags interval
  elements = { 198.51.100.10/32, 203.0.113.0/24 }
}
```

## Using a set in a rule
```nft
tcp dport 22 ip saddr @ssh_allow4 accept
```

## Updating a set without reloading the entire ruleset
```bash
sudo nft add element inet filter ssh_allow4 { 203.0.113.55/32 }
sudo nft delete element inet filter ssh_allow4 { 198.51.100.10/32 }
sudo nft list set inet filter ssh_allow4
```
