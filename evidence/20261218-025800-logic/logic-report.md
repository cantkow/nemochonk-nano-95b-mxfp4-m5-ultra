# Logic Assessment Findings: nemochonk-nano-95b-mxfp4-m5

- Model: `NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL`
- Recipe: [BobClawblaw/nemochonk-nano-95b-mxfp4-m5-ultra](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/)
- Endpoint: `http://127.0.0.1:8888`
- Recorded: `2026-12-18 02:59:09 UTC`
- **Thinking Off** (`max_tokens=16384`): **10/10** (100.0%) | 175.3 tok/s | 5804 completion tokens | 33.1 s sum | 0 cut
- **Thinking On** (`max_tokens=50176`): **10/10** (100.0%) | 168.4 tok/s | 5970 completion tokens | 18,481 reasoning chars | 35.5 s sum | 0 cut | 0 leaks

| # | ID | Category | Want | Thinking Off | Thinking On | Delta |
|---:|---|---|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 162.5 tok/s, 10.775s, 1751 tok) | **PASS** (`3`, 162.6 tok/s, 14.709s, 2392 tok, 9077c think) | both pass |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 14.5 tok/s, 0.138s, 2 tok) | **PASS** (`C`, 166.3 tok/s, 1.413s, 235 tok, 829c think) | both pass |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 196.4 tok/s, 4.506s, 885 tok) | **PASS** (`Bob`, 171.2 tok/s, 3.195s, 547 tok, 1689c think) | both pass |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 195.7 tok/s, 2.877s, 563 tok) | **PASS** (`Delta`, 172.9 tok/s, 2.441s, 422 tok, 1229c think) | both pass |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 164.4 tok/s, 1.563s, 257 tok) | **PASS** (`25`, 176.8 tok/s, 1.239s, 219 tok, 529c think) | both pass |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 167.4 tok/s, 1.511s, 253 tok) | **PASS** (`23`, 175.3 tok/s, 1.768s, 310 tok, 667c think) | both pass |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 226.5 tok/s, 1.96s, 444 tok) | **PASS** (`68`, 193.8 tok/s, 2.817s, 546 tok, 999c think) | both pass |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 160.7 tok/s, 5.451s, 876 tok) | **PASS** (`21`, 155.0 tok/s, 3.806s, 590 tok, 1896c think) | both pass |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 187.9 tok/s, 2.108s, 396 tok) | **PASS** (`58`, 185.5 tok/s, 2.237s, 415 tok, 670c think) | both pass |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 169.8 tok/s, 2.22s, 377 tok) | **PASS** (`100`, 160.8 tok/s, 1.828s, 294 tok, 896c think) | both pass |

- Full thinking-off transcript: `logic-off.transcript.md` (raw JSON: `logic-off.json`)
- Full thinking-on transcript (including full `reasoning_content`): `logic-thinking.transcript.md` (raw JSON: `logic-thinking.json`)
