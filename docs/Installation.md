# Installing nftables

> **Note:** Commands differ by distribution. The goal is to install the package, enable the service, and configure a persistent ruleset.

## Debian/Ubuntu
```bash
sudo apt update
sudo apt install -y nftables
sudo systemctl enable --now nftables
# Default file: /etc/nftables.conf
```

## RHEL/CentOS/Alma/Rocky
```bash
# CentOS 8+/Rocky/Alma
sudo dnf install -y nftables
# CentOS 7
sudo yum install -y epel-release
sudo yum install -y nftables

sudo systemctl enable --now nftables
# Service usually reads from:
systemctl cat nftables | sed -n '1,120p'
# Often: /etc/sysconfig/nftables.conf
```

## Making your rules persistent
- Edit the file loaded by the service (e.g., `/etc/nftables.conf` or `/etc/sysconfig/nftables.conf`).
- Apply and restart:
```bash
sudo nft -c -f /etc/sysconfig/nftables.conf
sudo systemctl restart nftables
sudo nft list ruleset
```
