# Logic Assessment Findings: nemochonk-nano-95b-mxfp4-m5

- Model: `NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL`
- Recipe: [cantkow/nemochonk-nano-95b-mxfp4-m5-ultra](https://github.com/cantkow/nemochonk-nano-95b-mxfp4-m5-ultra)
- Recorded: `2026-12-19 18:13:19 UTC`
- **Thinking Off** (`max_tokens=16384`): **10/10** (100.0%) | 215.0 tok/s | 5781 completion tokens | 26.9 s sum | 0 cut
- **Thinking On** (`max_tokens=50176`): **10/10** (100.0%) | 217.4 tok/s | 5206 completion tokens | 15,640 reasoning chars | 24.0 s sum | 0 cut | 0 leaks

| # | ID | Category | Want | Thinking Off | Thinking On | Delta |
|---:|---|---|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 179.6 tok/s, 10.299s, 1850 tok) | **PASS** (`3`, 205.2 tok/s, 8.822s, 1810 tok, 7186c think) | both pass |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 29.0 tok/s, 0.069s, 2 tok) | **PASS** (`C`, 193.7 tok/s, 1.27s, 246 tok, 919c think) | both pass |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 239.5 tok/s, 3.106s, 744 tok) | **PASS** (`Bob`, 221.5 tok/s, 1.815s, 402 tok, 1077c think) | both pass |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 263.7 tok/s, 2.825s, 745 tok) | **PASS** (`Delta`, 221.4 tok/s, 2.001s, 443 tok, 1326c think) | both pass |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 235.8 tok/s, 1.111s, 262 tok) | **PASS** (`25`, 233.5 tok/s, 0.728s, 170 tok, 320c think) | both pass |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 226.6 tok/s, 1.218s, 276 tok) | **PASS** (`23`, 237.2 tok/s, 1.543s, 366 tok, 767c think) | both pass |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 295.6 tok/s, 1.553s, 459 tok) | **PASS** (`68`, 248.6 tok/s, 2.249s, 559 tok, 1030c think) | both pass |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 202.7 tok/s, 3.868s, 784 tok) | **PASS** (`21`, 201.2 tok/s, 2.743s, 552 tok, 1811c think) | both pass |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 238.2 tok/s, 2.061s, 491 tok) | **PASS** (`58`, 255.7 tok/s, 1.744s, 446 tok, 663c think) | both pass |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 216.8 tok/s, 0.775s, 168 tok) | **PASS** (`100`, 204.6 tok/s, 1.036s, 212 tok, 541c think) | both pass |

- Full thinking-off transcript: `logic-off.transcript.md` (raw JSON: `logic-off.json`)
- Full thinking-on transcript (including full `reasoning_content`): `logic-thinking.transcript.md` (raw JSON: `logic-thinking.json`)
