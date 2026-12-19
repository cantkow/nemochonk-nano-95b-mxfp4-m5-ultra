# Speculative Decoding Report: nemochonk-nano-95b-mxfp4-m5 (speculative)

- Model: `NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL`
- Summary: drafted 385.8 vs plain 274.4 tok/s (1.41x); greedy parity 4/4 exact; engine 2.01 tok/rnd, 56% accept, 5.2 ms/rnd
- Engine rounds: **2.012 tok/round** | drafts/round 1.788 | accepted 56.1% | 5.21 ms/round

| Domain | Drafted (tok/s) | Undrafted (tok/s) | Speedup | Drafted TTFT | Parity | SHA |
|---|---:|---:|---:|---:|---|---|
| `prose` | 175.7 | 143.6 | 1.22x | - | EXACT | `e3b0c44298fc` |
| `code` | 923.9 | 662.3 | 1.39x | 0.932s | EXACT | `3d6ee93ca28d` |
| `structured` | 244.5 | 149.6 | 1.63x | 0.050s | EXACT | `640a1e62d7bf` |
| `list` | 199.2 | 142.2 | 1.40x | - | EXACT | `e3b0c44298fc` |
