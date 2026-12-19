# Logic Assessment Findings: nemochonk-nano-95b-mxfp4-m5

- Model: `NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL`
- Recipe: [cantkow/nemochonk-nano-95b-mxfp4-m5-ultra](https://github.com/cantkow/nemochonk-nano-95b-mxfp4-m5-ultra)
- Endpoint: `http://127.0.0.1:8888`
- Recorded: `2026-12-19 07:31:05 UTC`
- **Thinking Off** (`max_tokens=16384`): **10/10** (100.0%) | 200.4 tok/s | 7484 completion tokens | 37.3 s sum | 0 cut
- **Thinking On** (`max_tokens=50176`): **10/10** (100.0%) | 196.8 tok/s | 5207 completion tokens | 15,431 reasoning chars | 26.5 s sum | 0 cut | 0 leaks

| # | ID | Category | Want | Thinking Off | Thinking On | Delta |
|---:|---|---|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 184.4 tok/s, 18.42s, 3397 tok) | **PASS** (`3`, 190.1 tok/s, 8.468s, 1610 tok, 6341c think) | both pass |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 19.0 tok/s, 0.105s, 2 tok) | **PASS** (`C`, 169.6 tok/s, 1.468s, 249 tok, 934c think) | both pass |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 218.7 tok/s, 3.233s, 707 tok) | **PASS** (`Bob`, 199.0 tok/s, 2.678s, 533 tok, 1663c think) | both pass |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 235.1 tok/s, 2.905s, 683 tok) | **PASS** (`Delta`, 199.0 tok/s, 2.814s, 560 tok, 1634c think) | both pass |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 218.2 tok/s, 1.201s, 262 tok) | **PASS** (`25`, 207.8 tok/s, 0.818s, 170 tok, 320c think) | both pass |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 210.6 tok/s, 1.249s, 263 tok) | **PASS** (`23`, 218.9 tok/s, 1.827s, 400 tok, 828c think) | both pass |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 278.3 tok/s, 1.786s, 497 tok) | **PASS** (`68`, 222.1 tok/s, 2.517s, 559 tok, 1030c think) | both pass |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 190.1 tok/s, 4.814s, 915 tok) | **PASS** (`21`, 168.0 tok/s, 2.738s, 460 tok, 1457c think) | both pass |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 215.3 tok/s, 2.703s, 582 tok) | **PASS** (`58`, 227.3 tok/s, 1.958s, 445 tok, 662c think) | both pass |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 189.2 tok/s, 0.93s, 176 tok) | **PASS** (`100`, 188.9 tok/s, 1.17s, 221 tok, 562c think) | both pass |

- Full thinking-off transcript: `logic-off.transcript.md` (raw JSON: `logic-off.json`)
- Full thinking-on transcript (including full `reasoning_content`): `logic-thinking.transcript.md` (raw JSON: `logic-thinking.json`)
