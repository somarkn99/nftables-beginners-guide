# nftables Beginners Guide

> A practical and simplified guide to start working with **nftables**: installation, core concepts, writing rules, sets, logging, monitoring, migration from iptables, and security best practices.

## Why nftables?
- Modern replacement for **iptables/ip6tables/arptables/ebtables** in a single tool: `nft`.
- **Clearer syntax**, **better performance**, and built-in **sets**.
- Same rule works for **IPv4** and **IPv6** (using `table inet`).

## Guide Contents
- ✅ [Installation](docs/Installation.md)
- ✅ [Quickstart](docs/Quickstart.md)
- ✅ [Core Concepts](docs/Concepts.md)
- ✅ [Rules Syntax](docs/Rules_Syntax.md)
- ✅ [Using Sets](docs/Sets.md)
- ✅ [Logging & Monitoring](docs/Logging_Monitoring.md)
- ✅ [Working with Docker/Kubernetes](docs/Docker_K8s.md)
- ✅ [Migration from iptables](docs/Migration_from_iptables.md)
- ✅ [Security Best Practices](docs/Security_Best_Practices.md)
- ✅ [Troubleshooting](docs/Troubleshooting.md)
- ✅ [Recipe: Cloudflare Allowlist](docs/Cloudflare_Allowlist_Recipe.md)
- ✅ [FAQ](docs/FAQ.md)

## Quick Examples
- Minimal ruleset: [`examples/minimal-http-only.nft`](examples/minimal-http-only.nft)
- Cloudflare Allowlist: [`examples/cloudflare-allowlist.nft`](examples/cloudflare-allowlist.nft)
- Cloudflare sets update script: [`scripts/update-cloudflare-sets.sh`](scripts/update-cloudflare-sets.sh)

## How to use
1. Read **Quickstart**.
2. Edit an example from `examples/`.
3. Apply rules:
   ```bash
   sudo nft -c -f path/to/file.nft   # syntax check
   sudo nft -f path/to/file.nft      # apply
   ```
4. Make it persistent via system service (see: [Installation](docs/Installation.md)).

## Contributing
See [CONTRIBUTING.md](CONTRIBUTING.md).

---

## Credits

- [Somar kesen](https://www.linkedin.com/in/somarkesen/)

## License
MIT License – see [LICENSE](LICENSE).


