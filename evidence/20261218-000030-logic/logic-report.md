# Logic Assessment Findings: nemochonk-nano-95b-mxfp4-m5

- Model: `NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL`
- Endpoint: `http://127.0.0.1:8888`
- Recorded: `2026-12-18 00:02:01 UTC`
- **Thinking Off** (`max_tokens=16384`): **10/10** (100.0%) | 178.1 tok/s | 8702 completion tokens | 48.9 s sum | 0 cut
- **Thinking On** (`max_tokens=50176`): **10/10** (100.0%) | 170.9 tok/s | 7139 completion tokens | 23,034 reasoning chars | 41.8 s sum | 0 cut | 0 leaks

| # | ID | Category | Want | Thinking Off | Thinking On | Delta |
|---:|---|---|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 168.9 tok/s, 28.369s, 4791 tok) | **PASS** (`3`, 163.5 tok/s, 22.486s, 3677 tok, 14128c think) | both pass |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 25.6 tok/s, 0.078s, 2 tok) | **PASS** (`C`, 160.9 tok/s, 1.479s, 238 tok, 888c think) | both pass |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 195.7 tok/s, 3.925s, 768 tok) | **PASS** (`Bob`, 182.2 tok/s, 2.387s, 435 tok, 1208c think) | both pass |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 210.4 tok/s, 3.441s, 724 tok) | **PASS** (`Delta`, 186.8 tok/s, 2.489s, 465 tok, 1248c think) | both pass |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 179.2 tok/s, 1.434s, 257 tok) | **PASS** (`25`, 186.2 tok/s, 1.176s, 219 tok, 529c think) | both pass |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 179.9 tok/s, 1.401s, 252 tok) | **PASS** (`23`, 188.4 tok/s, 1.645s, 310 tok, 667c think) | both pass |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 204.0 tok/s, 1.701s, 347 tok) | **PASS** (`68`, 204.5 tok/s, 2.836s, 580 tok, 1087c think) | both pass |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 174.4 tok/s, 4.586s, 800 tok) | **PASS** (`21`, 145.5 tok/s, 3.882s, 565 tok, 1897c think) | both pass |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 207.9 tok/s, 1.847s, 384 tok) | **PASS** (`58`, 195.4 tok/s, 2.098s, 410 tok, 665c think) | both pass |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 181.6 tok/s, 2.076s, 377 tok) | **PASS** (`100`, 186.0 tok/s, 1.29s, 240 tok, 717c think) | both pass |

- Full thinking-off transcript: `logic-off.transcript.md` (raw JSON: `logic-off.json`)
- Full thinking-on transcript (including full `reasoning_content`): `logic-thinking.transcript.md` (raw JSON: `logic-thinking.json`)
