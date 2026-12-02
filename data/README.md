# Data

Synthetic only. No customer data.

- generation/: tuple and ticket generation prompts, with the random seed used, so the set is reproducible.
- golden_v1/: frozen set of 100 tickets and labels. Never tune on it. CHECKSUMS.sha256 is verified in CI.
