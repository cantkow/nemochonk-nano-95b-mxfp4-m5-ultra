# Logic Assessment Findings: nemochonk-nano-95b-mxfp4-m5

- Model: `NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL`
- Recipe: [BobClawblaw/nemochonk-nano-95b-mxfp4-m5-ultra](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/)
- Endpoint: `http://127.0.0.1:8888`
- Recorded: `2026-12-18 01:18:00 UTC`
- **Thinking Off** (`max_tokens=16384`): **10/10** (100.0%) | 180.3 tok/s | 8617 completion tokens | 47.8 s sum | 0 cut
- **Thinking On** (`max_tokens=50176`): **10/10** (100.0%) | 174.5 tok/s | 7537 completion tokens | 24,605 reasoning chars | 43.2 s sum | 0 cut | 0 leaks

| # | ID | Category | Want | Thinking Off | Thinking On | Delta |
|---:|---|---|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 169.9 tok/s, 27.7s, 4706 tok) | **PASS** (`3`, 167.6 tok/s, 24.319s, 4075 tok, 15699c think) | both pass |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 25.6 tok/s, 0.078s, 2 tok) | **PASS** (`C`, 162.7 tok/s, 1.463s, 238 tok, 888c think) | both pass |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 202.7 tok/s, 3.789s, 768 tok) | **PASS** (`Bob`, 185.2 tok/s, 2.349s, 435 tok, 1208c think) | both pass |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 212.9 tok/s, 3.4s, 724 tok) | **PASS** (`Delta`, 188.6 tok/s, 2.465s, 465 tok, 1248c think) | both pass |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 180.5 tok/s, 1.424s, 257 tok) | **PASS** (`25`, 189.6 tok/s, 1.155s, 219 tok, 529c think) | both pass |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 193.0 tok/s, 1.306s, 252 tok) | **PASS** (`23`, 188.3 tok/s, 1.646s, 310 tok, 667c think) | both pass |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 202.7 tok/s, 1.712s, 347 tok) | **PASS** (`68`, 205.2 tok/s, 2.826s, 580 tok, 1087c think) | both pass |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 177.0 tok/s, 4.519s, 800 tok) | **PASS** (`21`, 157.1 tok/s, 3.596s, 565 tok, 1897c think) | both pass |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 210.5 tok/s, 1.824s, 384 tok) | **PASS** (`58`, 197.8 tok/s, 2.073s, 410 tok, 665c think) | both pass |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 185.2 tok/s, 2.036s, 377 tok) | **PASS** (`100`, 183.8 tok/s, 1.306s, 240 tok, 717c think) | both pass |

- Full thinking-off transcript: `logic-off.transcript.md` (raw JSON: `logic-off.json`)
- Full thinking-on transcript (including full `reasoning_content`): `logic-thinking.transcript.md` (raw JSON: `logic-thinking.json`)
