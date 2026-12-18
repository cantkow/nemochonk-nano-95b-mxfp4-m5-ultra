# Speculative Decoding Report: nemochonk-nano-95b-mxfp4-m5 (speculative)

- Model: `NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL`
- Summary: drafted 177.5 vs plain 115.6 tok/s (1.54x); greedy parity 4/4 exact; engine 2.17 tok/rnd, 54% accept, 12.2 ms/rnd
- Engine rounds: **2.165 tok/round** | drafts/round 2.133 | accepted 54.2% | 12.20 ms/round

| Domain | Drafted (tok/s) | Undrafted (tok/s) | Speedup | Drafted TTFT | Parity | SHA |
|---|---:|---:|---:|---:|---|---|
| `prose` | 150.7 | 115.4 | 1.31x | - | EXACT | `e3b0c44298fc` |
| `code` | 177.9 | 115.0 | 1.55x | - | EXACT | `e3b0c44298fc` |
| `structured` | 220.2 | 117.3 | 1.88x | 0.056s | EXACT | `fa111d7ef0bc` |
| `list` | 161.1 | 114.8 | 1.40x | - | EXACT | `e3b0c44298fc` |
