# Speculative Decoding Report: nemochonk-nano-95b-mxfp4-m5 (speculative)

- Model: `NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL`
- Summary: drafted 443.1 vs plain 271.9 tok/s (1.63x); greedy parity 4/4 exact; engine 2.28 tok/rnd, 50% accept, 5.2 ms/rnd
- Engine rounds: **2.281 tok/round** | drafts/round 2.532 | accepted 50.2% | 5.15 ms/round

| Domain | Drafted (tok/s) | Undrafted (tok/s) | Speedup | Drafted TTFT | Parity | SHA |
|---|---:|---:|---:|---:|---|---|
| `prose` | 183.1 | 142.4 | 1.29x | - | EXACT | `e3b0c44298fc` |
| `code` | 1071.4 | 657.2 | 1.63x | 0.850s | EXACT | `3d6ee93ca28d` |
| `structured` | 308.3 | 147.2 | 2.09x | 0.046s | EXACT | `053ab9c7a6e8` |
| `list` | 209.5 | 140.8 | 1.49x | - | EXACT | `e3b0c44298fc` |
