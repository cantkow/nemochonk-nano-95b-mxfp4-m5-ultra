# Speculative Decoding Report: nemochonk-nano-95b-mxfp4-m5 (speculative)

- Model: `NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL`
- Summary: drafted 169.8 vs plain 113.5 tok/s (1.50x); greedy parity 4/4 exact; engine 1.98 tok/rnd, 54% accept, 11.6 ms/rnd
- Engine rounds: **1.977 tok/round** | drafts/round 1.795 | accepted 54.0% | 11.64 ms/round

| Domain | Drafted (tok/s) | Undrafted (tok/s) | Speedup | Drafted TTFT | Parity | SHA |
|---|---:|---:|---:|---:|---|---|
| `prose` | 141.0 | 113.5 | 1.24x | - | EXACT | `e3b0c44298fc` |
| `code` | 154.1 | 112.9 | 1.36x | - | EXACT | `e3b0c44298fc` |
| `structured` | 219.4 | 115.5 | 1.90x | 0.050s | EXACT | `ee46d7e43576` |
| `list` | 164.6 | 112.1 | 1.47x | - | EXACT | `e3b0c44298fc` |
