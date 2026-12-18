# Speculative Decoding Report: nemochonk-nano-95b-mxfp4-m5 (speculative)

- Model: `NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL`
- Summary: drafted 179.9 vs plain 116.2 tok/s (1.55x); greedy parity 4/4 exact; engine 2.15 tok/rnd, 55% accept, 12.0 ms/rnd
- Engine rounds: **2.151 tok/round** | drafts/round 2.071 | accepted 55.2% | 11.96 ms/round

| Domain | Drafted (tok/s) | Undrafted (tok/s) | Speedup | Drafted TTFT | Parity | SHA |
|---|---:|---:|---:|---:|---|---|
| `prose` | 152.7 | 115.5 | 1.32x | - | EXACT | `e3b0c44298fc` |
| `code` | 180.2 | 115.1 | 1.57x | - | EXACT | `e3b0c44298fc` |
| `structured` | 222.9 | 118.5 | 1.88x | 0.055s | EXACT | `fa111d7ef0bc` |
| `list` | 163.8 | 115.9 | 1.41x | - | EXACT | `e3b0c44298fc` |
