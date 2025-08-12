# Troubleshooting

- **Lost SSH after applying new rules**:  
  Use an open session to revert:
  ```bash
  sudo nft flush ruleset
  sudo systemctl restart nftables
  ```

- **nftables service does not load my rules on restart:**:  
  Check the file path used by the service:
  ```bash
  systemctl cat nftables
  ```
  Then place your rules in the file after `-f` (e.g., `/etc/sysconfig/nftables.conf`).

- **Docker not behaving as expected**:  
  Remember that ports published on the host are subject to the `input` chain.
