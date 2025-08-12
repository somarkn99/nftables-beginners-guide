# Core Concepts

- **table**: A logical container for rules (e.g., `table inet filter`).
- **chain**: A sequence of rules within a table (e.g., `chain input`).
- **hook**: The attachment point (input/forward/output) along with a **priority**.
- **policy**: The default action for the chain (accept/drop).
- **rule**: A match condition plus an action (match → accept/drop/reject/log/…).
- **set**: A collection (IPs/ports/…), useful for performance and management.
- **ct state**: Connection state (established/related/new/invalid).

It’s recommended to use `table inet` because it works with both IPv4 and IPv6 at the same time.
