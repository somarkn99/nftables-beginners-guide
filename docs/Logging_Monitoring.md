# Logging & Monitoring

## Logging events with nftables
```nft
tcp dport {80,443} log prefix "WEB_PORT " group 0
```

- `prefix`: A fixed text string to make filtering easier in syslog/rsyslog/journal
- View the logs:
  ```bash
  sudo journalctl -k -f | grep WEB_PORT
  ```

## Counters
Add a `counter` to any rule:
```nft
tcp dport 22 counter accept comment "SSH hits"
```
Then:
```bash
sudo nft list ruleset -a
```

## Integration with Prometheus/Grafana
- Collect counters from `journalctl` or via `node-exporter/textfile`.
- Enable `Loki/Promtail` to display logs in Grafana dashboards.
