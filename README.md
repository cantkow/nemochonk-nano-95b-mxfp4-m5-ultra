# Mistral 5 Nano Preview (NemoChonk-95B-A7B MXFP4 + MTP-3 + Pixtral Vision, 1M Context) on Apple M5 Ultra

![Mistral 5 Nano Preview (NemoChonk) on Apple M5 Ultra](social-card.png)

**[Live Telemetry Dossier (`20261218-025800-logic`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-025800-logic/)** | **[1M Prefill Sweep (`20261218-012002-prefill-1m`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-012002-prefill-1m/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/)** | **[PR Code & Diff (`feat/nemochonk-metal`)](docs/PR.md)** | **[Browse Source (`30` files)](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&dir=source)** | **[Download `.tar.gz`](https://recipes.c21r.com/archives/nemochonk-nano-95b-mxfp4-m5-ultra.tar.gz)**

Official [`mistralai/NemoChonk-Nano-95B-A7B-Preview`](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) checkpoint (**95B total / 7B active**, MXFP4 routed experts + BF16 dense/attention/shared/embed/head, `58.98 GiB` on disk, no re-quantization required) running natively on **Apple M5 Ultra** via TensorFold Metal 4 NAX (`mistral5` family, `6c49255154` on `feat/nemochonk-metal`) with **1M (`1,048,576`) native context**, **MTP-3 speculative decoding**, **30-layer Pixtral vision**, **xgrammar structured output**, **prompt caching with warm turns (`--prompt-cache-gib 16`)**, **optional-reasoning `thinking_budget`**, **Tekken v15** tokenizer/renderer, and **`--no-thinking` default** (`76.58 GiB` base Metal residency at 1M + `16 GiB` prompt cache; `66.30 GiB` base at 131K for 96 GB Macs).

## Headline Results (`20261218-025800-logic` @ 1M vs Prior `c6937527ce`)

Comparing the prior 1M run without prompt caching or `thinking_budget` (`20261218-011629-logic`, commit `c6937527ce`) against the current 1M qualification (`20261218-025800-logic`, commit `6c49255154`, `--prompt-cache-gib 16`, `thinking_budget = true`, `TF_M5_Q8=1`, `1,048,576` window):

| Metric | Prior 1M (`c6937527ce`) | Current 1M + Cache + Budget (`6c49255154`) | Delta |
|---|---:|---:|---:|
| **Hermes Agentic** | PASS (`18.1s`, `0.0%` cache, `2.68s` TTFT) | **PASS (`7.5s`, `88.6%` cache, `0.49s` TTFT)** | **`-58.6%`** wall time (**`5.5x`** TTFT) |
| **Speculative drafted (avg)** | `179.9 tok/s` (`1.55x`, `4/4` exact) | **`169.8 tok/s`** | **`1.50x`** vs `113.5` plain (`4/4` exact) |
| **Peak structured decode (256 tok)** | `222.9 tok/s` (`1.88x`) | **`219.4 tok/s`** | **`1.90x`** vs `115.5` plain |
| **Logic (thinking off, 16K)** | `10/10` (`180.3 tok/s`, `47.8s`) | **`10/10` (`175.3 tok/s`, `33.1s`)** | **`10/10`** (peak `226.5` on `code-trace`) |
| **Logic (thinking on, 50K)** | `10/10` (`174.5 tok/s`, `43.2s`) | **`10/10` (`168.4 tok/s`, `35.5s`)** | **`10/10`** (`0` cut, `0` leaks) |
| **GSM8K-50 (thinking off)** | `39/50` (`190.7 tok/s`, `43s`) | **`37/50` (`171.3 tok/s`, `44s`)** | `0` errors |
| **MMLU-57 (thinking off)** | `34/57` (`140.3 tok/s`, `20s`) | **`33/57` (`115.5 tok/s`, `23s`)** | `0` errors |
| **Prefill (4.4K / 17.5K / 35.0K)** | `6,621 / 6,833 / 6,694 tok/s` | **`6,006 / 6,606 / 6,365 tok/s`** | includes snapshot saves & warm queue |
| **1M Cold Prefill (`1,023,766` tok)** | `1,971.0 tok/s` (`519.4s`) | *(from `20261218-012002-prefill-1m`)* | `65%` free RAM idle & busy |
| **1M NIAH Recall (50% depth)** | `4/4 (100%)` | *(from `niah-1m-20261218.json`)* | `131K / 262K / 525K / 1,008K` exact |
| **Structured (`xgrammar`)** | `18/18` (`153.6 tok/s`) | **`18/18` (`150.3 tok/s`)** | `drafted == plain 12/12` |
| **Tools** | `3/5` (`193.6 tok/s`) | **`3/5` (`174.4 tok/s`)** | same duplicate-call note below |
| **Built-in Vision** | `6/6` (`124.6 tok/s`, `1.7s`) | **`6/6` (`119.6 tok/s`, `1.8s`)** | `100.0%` |
| **Prompt cache / `thinking_budget`** | `false` / `false` | **`true` (`16 GiB`) / `true`** | `warm_turns = true`, `think_start`-gated |

*(Binary SHA-256 `c7a27048844a420fdad0ad9349d17afac00f75c4d7866b68f2ca77e1fdb84b26`, commit `6c49255154`. Prior 1M run [`20261218-011629-logic`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-011629-logic/) ran `c6937527ce`, and 131K run [`20261218-000030-logic`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-000030-logic/) ran `92543f85dc` at `66.30 GiB`.)*

## Weights & Artifacts (Pinned Revision `734979ee`)

This recipe runs directly off the official Hugging Face release [`mistralai/NemoChonk-Nano-95B-A7B-Preview`](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) at revision `734979ee6f2e51b194a223139ce58b00f7a6dde2` (`63.33 GB` / `58.98 GiB` total across all 10 files; every weight and tokenizer file matches exact byte counts):

| File | Bytes | Size | SHA-256 / Blob OID (prefix) |
|---|---:|---:|---|
| `consolidated-00001-of-00004.safetensors` | `19,998,636,842` | `18.63 GiB` | `fb08cf9f7223770f` |
| `consolidated-00002-of-00004.safetensors` | `19,978,548,978` | `18.61 GiB` | `3a3ba23bf73fa709` |
| `consolidated-00003-of-00004.safetensors` | `19,998,712,196` | `18.63 GiB` | `d998a1fe93e5a4a1` |
| `consolidated-00004-of-00004.safetensors` | `3,314,684,526` | `3.09 GiB` | `35a2da7f086e5391` |
| `consolidated.safetensors.index.json` | `5,169,469` | `4.93 MiB` | `d87754a3392d0d27` |
| `tekken.json` | `33,528,416` | `31.98 MiB` | `a95a0860a295a1e7` |
| `params.json` | `3,908` | `3.82 KiB` | `78f3dd24695a9b8b` |

*(Both the `mtp_layers.0` MTP-3 drafter and the 30-layer Pixtral vision tower are bundled inside the official checkpoint; no separate drafter download is needed.)*

## Architecture & Metal Memory Footprint

- **Model architecture:** 72 layers (`40` blocks in TensorFold `mistral5`, hybrid pattern `M-M-M*EM...`: `8` full DSA attention + `32` GDP linear + FFN/MoE), `dim=3072`, `n_heads=16`, `n_kv_heads=1`, `head_dim=256`, `hidden_dim=12288`, `512` routed MXFP4 experts (`top-10`, `expert_hidden_dim=4096`, `expert_latent_dim=768`, `routed_scale=3.16`, `shortcut_moe_pos1=true`), `1` shared expert, DSA sparse attention (`topk=2048`), `nope` (no RoPE/YaRN override needed for 1M), GDP linear layers (`24` QK/V heads, `3` Householder transforms), 3-stream wide residuals, `squared_relu` FFN, Tekken v15 tokenizer (`vocab_size=262,144`, `1,000` special tokens), `max_position_embeddings=1,048,576`.
- **Metal memory (`1` stream, `TF_M5_Q8=1`, `mtp=3`, `vision=on`):** **`76.58 GiB`** at `1,048,576` context (loaded in `33.5s`; or **`66.30 GiB`** at `131,072` context via `CONTEXT=131072`):
  - `53.94 GiB` base aligned Metal weights (MXFP4 routed experts + BF16 backbone/embed/head)
  - `1.74 GiB` MTP-3 drafter (`mtp_layers.0`, `depth=3`, DSA `topk=2048`)
  - `3.11 GiB` Pixtral 30-layer ViT + `2x2` `patch_merger` (`58.79 GiB` total weights)
  - `4.44 GiB` on-the-fly Q8/Q4 decode weights (`group-64` Q8 dense + `group-32` Q4 draft-only `lm_head`; BF16 retained for NAX prefill)
  - `11.38 GiB` recurrent/KV state at 1M (`4.00 GiB` K + `4.00 GiB` V + `2.00 GiB` indexer K + `1.25 GiB` MTP KV/IK + GDP/history; `1.54 GiB` at 131K)
  - `1.97 GiB` scratch buffers at 1M (including `0.50 GiB` `dsa_scores` and `0.71 GiB` vision scratch for up to `12,100` patches / `1540x1540`; `1.53 GiB` at 131K)

## Engine & PR Patch Highlights (`6c49255154`)

See the dedicated **[PR Patch & Diff page](docs/PR.md)** for the 5 individual `git format-patch` files, the combined `480 KB` unified diff (`patches/feat-nemochonk-metal.diff`), `SHA256SUMS.txt`, all 30 added/modified TensorFold source files (`source/`), and `git am` / `git apply` instructions against upstream `ashhart/TensorFold@c44436b7a5`.

- **MTP-3 speculative decoding:** Exact `M=1..4` batched verification, deferred `keepSlot` rollback blit inside the next `forwardSlotEx` command buffer, post-norm `h` for both `d=0` and `d>=1`, and a lossless draft-only `group-32` Q4 `lm_head` (`m5_q4_quant` / `m5_q4_mv_f32_c1`) running at `0.417-0.431 ms` (`1,052-1,086 GB/s`) for the `262K` vocab.
- **Bit-exact parity (`tf-m5-bench --verify`):** `max_abs=0.000e0` on both `TF_M5_Q8=1` and `TF_M5_Q8=0` across `short`, `rollback` (`keep=1..3`), `cross128`, `cross2048`, and `15x cross2048_repeat` (after deterministic prefix-sum compaction in `m5_dsa_topk` and separate `threadgroup float tgv[8]` variance storage in `m5_layernorm`). Set `TF_M5_Q8=0` if you want pure BF16 decode with zero target-weight quantization.
- **Pixtral 30-layer ViT (`--vision`):** Metal 4 NAX FlashAttention (`m5_vis_attn_nax`), `2x2` channel-first `patch_merger`, `gelu_tanh`, `[IMG]`/`[IMG_BREAK]`/`[IMG_END]` row pieces, `m5_scatter_vis_wide`, and v15 template single-trailing-image reordering. 30-layer NAX vs fallback (`12x12` = 144 patches): `max_abs=0.02734`, `rel_rmse=0.02598`, `nonfinite=0`. Median encode latency on M5 Ultra: `336x336` (`576 -> 144 tok`) `24.3 ms`, `896x896` (`4,096 -> 1,024 tok`) `271.4 ms`, `1540x1540` (`12,100 -> 3,025 tok`) `1,749.5 ms`. Vision + MTP-3 greedy parity verified `exact=True` on `object-count` (`113` tok) and `multi-image-compare` (`50` tok).
- **Default `--no-thinking` & `thinking_budget`:** Thinking is off unless the request explicitly enables it via `chat_template_kwargs.enable_thinking` (or `reasoning_effort`). Optional `think_start` token gating in `lanes/stream.zig` arms `thinking_budget` only when `[THINK]` is emitted at token 0 and counts tokens after it (including mid-batch inside the first speculative verify window), leaving direct answers untouched. Verified live at budgets `1`, `16`, `64`, structured JSON schema + `32` (`{"p": 101, "q": 103}` after `116` reasoning chars), and direct-answer (`enable_thinking: false`, budgets `4` and `8`, zero injected closers).
- **Prompt caching & warm turns (`--prompt-cache-gib 16`):** GPU blit snapshots copy GDP `ssm`/`conv`, 8 full-attention KV/indexer prefixes, and optional MTP-3 KV/indexer prefixes (`~25 MiB + 11.25 KiB/tok`) into a dedicated `snap_resident` Metal 4 residency set, keyed with `lookahead = 1`, `warm = .on`, and `repeat_min = 1`. Cached vision images are skipped before invoking ViT, prefill tails stay on BF16 (`allow_q8 = false` in `step`), and MTP-less snapshots are safely rejected and discarded if requested with `draft=true`. On `9,756`-token prompts, shared system branches hit `9,744/9,756` (`0.057s` vs `1.773s` cold TTFT, exact SHA `f1d0e6febc8d` across drafted/undrafted), exact repeats hit `9,755/9,756` (`0.018s` TTFT, exact SHA `4e92b38318fb`), and vision repeats hit `2,200/2,201` (`0.016s` vs `0.771s` cold TTFT, exact SHA `38ee7180e525`). On multi-turn `agentic-hermes`, warm cache rose from `0.0%` to **`88.6%`**, cutting avg TTFT from `2.68s` to **`0.49s`** and total wall time from `18.1s` to **`7.5s`**.

## Quick Start

### 1. Clone Recipe & Build TensorFold Native (Zig 0.17.0, macOS Metal 4)

```bash
git clone https://recipes.c21r.com/git/nemochonk-nano-95b-mxfp4-m5-ultra.git
git clone --branch feat/nemochonk-metal --single-branch https://recipes.c21r.com/git/TensorFold.git ~/github/TensorFold-nemochonk
cd ~/github/TensorFold-nemochonk
git checkout 6c492551546451224d8584677d7cd554c162f884
zig build native -Doptimize=ReleaseFast
```

*(Hosted directly on `recipes.c21r.com` over public Git Smart HTTP; no GitHub account or token is required. You can also clone upstream `https://github.com/ashhart/TensorFold.git` at `c44436b7a5` and apply the bundled patches from `patches/`, or browse all 30 modified/added source files directly under `source/`.)*

### 2. Optional: Build `libtfgrammar.dylib` (Structured Output & Tool Grammar)

For JSON schema / regex structured output and constrained tool calling (`18/18` in the qualification gate below), build `libtfgrammar.dylib` alongside `zig-out/native/lib/` from pinned `xgrammar v0.2.8`:

```bash
git clone --branch v0.2.8 --recurse-submodules https://github.com/mlc-ai/xgrammar ~/src/xgrammar-v0.2.8
cd ~/github/TensorFold-nemochonk
zig build grammar -Dxgrammar=$HOME/src/xgrammar-v0.2.8
```

*(Verify the Mistral v15 tool grammar with `zig build test-grammar-tools -Dxgrammar=$HOME/src/xgrammar-v0.2.8`.)*

### 3. Download Official Weights

```bash
hf download mistralai/NemoChonk-Nano-95B-A7B-Preview \
  --revision 734979ee6f2e51b194a223139ce58b00f7a6dde2 \
  --local-dir ~/models/NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL
```

### 4. Serve on `0.0.0.0:8888`

```bash
cd nemochonk-nano-95b-mxfp4-m5-ultra
TENSORFOLD_API_KEY="change-me" ./serve_target.sh up 8888
./serve_target.sh status 8888
```

*(Non-loopback binds on `0.0.0.0` require `TENSORFOLD_API_KEY` via `Authorization: Bearer` or `x-api-key`. Default `CONTEXT=1048576` uses `76.58 GiB` base Metal residency plus `PROMPT_CACHE_GIB=16` (`~11.28 GiB` per full 1M snapshot; set `PROMPT_CACHE_GIB=0` to disable); on 96 GB Macs, pass `CONTEXT=131072 PROMPT_CACHE_GIB=4` for `66.30 GiB` base.)*

### 5. Boot on Startup (macOS `LaunchDaemon`)

Copy [`launchd/com.tensorfold.nemochonk-mxfp4.daemon.example.plist`](launchd/com.tensorfold.nemochonk-mxfp4.daemon.example.plist) to `/Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist`, replace `YOUR_USER` and `YOUR_API_KEY`, and install it owned by `root:wheel` with mode `600`:

```bash
sudo cp launchd/com.tensorfold.nemochonk-mxfp4.daemon.example.plist /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
sudo chown root:wheel /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
sudo chmod 600 /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
sudo launchctl enable system/com.tensorfold.nemochonk-mxfp4
sudo launchctl bootstrap system /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
```

## Qualification (`recipe-harness` Run `20261218-025800-logic` @ 1M Context)

Full scrubbed transcripts and summaries are archived in [`evidence/20261218-025800-logic/`](evidence/20261218-025800-logic/), [`evidence/20261218-011629-logic/`](evidence/20261218-011629-logic/), [`evidence/20261218-012002-prefill-1m/`](evidence/20261218-012002-prefill-1m/), and [`evidence/niah-1m-20261218.json`](evidence/niah-1m-20261218.json).

### 1M context cold prefill sweep (`20261218-012002-prefill-1m`) & NIAH recall

[Run `20261218-012002-prefill-1m` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-012002-prefill-1m/) (`plans/prefill-1m.toml`, thinking off, `max_tokens=8`, `temperature=0`, `65%` system-wide free memory both idle and busy; decode tok/s and MTP-3 acceptance from `server.log`):

| Prompt Tokens | Cold Prefill (tok/s) | TTFT (s) | Decode (tok/s) | MTP-3 Accept |
|---:|---:|---:|---:|---:|
| `4,425` | **`6,624.3`** | `0.668` | `147.4` | `3/8` |
| `34,964` | **`6,685.3`** | `5.230` | `148.4` | `3/5` |
| `131,012` | **`5,553.5`** | `23.591` | `138.6` | `4/4` |
| `262,293` | **`4,418.3`** | `59.365` | `93.8` | `4/6` |
| `524,204` | **`3,089.6`** | `169.667` | `59.6` | `4/6` |
| `1,023,766` | **`1,971.0`** | `519.426` | `30.9` | `4/4` |

**Needle-in-a-Haystack (50% depth, unique random passkey, `temperature=0`, `thinking=false`, `6`-token verbatim reply, `0` reasoning tokens):**

| Target Bucket | Prompt Tokens | Passkey | Result | TTFT (s) | Prefill (tok/s) | Decode (tok/s) | MTP-3 Accept |
|---|---:|---|---|---:|---:|---:|---:|
| `131K` | `131,184` | `SILVER-748118` | **PASS** (exact, `stop`) | `23.69` | `5,538.7` | `138.5` | `3/4` |
| `262K` | `262,207` | `CEDAR-783887` | **PASS** (exact, `stop`) | `59.35` | `4,418.1` | `100.8` | `4/4` |
| `524K` | `524,707` | `SILVER-990356` | **PASS** (exact, `stop`) | `170.08` | `3,085.1` | `63.9` | `3/4` |
| `1M` | `1,008,070` | `AMBER-790405` | **PASS** (exact, `stop`) | `505.44` | `1,994.4` | `29.8` | `3/4` |

### 10-question logic gate (Thinking Off vs Thinking On)

Live interactive results (side-by-side Before/After replies and full Chain of Thought): [10-Question Logic Gate](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/) | [Run `20261218-025800-logic` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-025800-logic/)

- **Thinking Off** (`max_tokens=16,384`): **10/10 (100.0%)** | **175.3 tok/s** | 5,804 completion tokens | 33.1s total | 0 truncated
- **Thinking On** (`max_tokens=50,176`): **10/10 (100.0%)** | **168.4 tok/s** | 5,970 completion tokens | 18,481 reasoning chars | 35.5s total | 0 truncated | 0 `<think>` leaks

| # | Question | Dimension | Ground Truth | Thinking Off | Thinking On | Delta | Trace |
|---:|---|---|---:|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 162.5 tok/s, 10.78s, 1,751 tok) | **PASS** (`3`, 162.6 tok/s, 14.71s, 2,392 tok, 9,077c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/river-capacity/) |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 14.5 tok/s, 0.14s, 2 tok) | **PASS** (`C`, 166.3 tok/s, 1.41s, 235 tok, 829c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/syllogism/) |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 196.4 tok/s, 4.51s, 885 tok) | **PASS** (`Bob`, 171.2 tok/s, 3.19s, 547 tok, 1,689c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/knights-knaves/) |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 195.7 tok/s, 2.88s, 563 tok) | **PASS** (`Delta`, 172.9 tok/s, 2.44s, 422 tok, 1,229c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/scheduling-csp/) |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 164.4 tok/s, 1.56s, 257 tok) | **PASS** (`25`, 176.8 tok/s, 1.24s, 219 tok, 529c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/bayes-base-rate/) |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 167.4 tok/s, 1.51s, 253 tok) | **PASS** (`23`, 175.3 tok/s, 1.77s, 310 tok, 667c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/state-tracking/) |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 226.5 tok/s, 1.96s, 444 tok) | **PASS** (`68`, 193.8 tok/s, 2.82s, 546 tok, 999c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/code-trace/) |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 160.7 tok/s, 5.45s, 876 tok) | **PASS** (`21`, 155.0 tok/s, 3.81s, 590 tok, 1,896c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/adversarial-pigeonhole/) |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 187.9 tok/s, 2.11s, 396 tok) | **PASS** (`58`, 185.5 tok/s, 2.24s, 415 tok, 670c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/modular-crt/) |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 169.8 tok/s, 2.22s, 377 tok) | **PASS** (`100`, 160.8 tok/s, 1.83s, 294 tok, 896c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/dedup-invariant/) |

### speculative decoding (drafted vs undrafted)

- **Speculative Decoding**: Drafted **169.8 tok/s** vs Undrafted **113.5 tok/s** (**1.50x** speedup) | Greedy parity **4/4** exact | Engine **1.98 tok/round**, 54% accepted

| Domain | Drafted (tok/s) | Undrafted (tok/s) | Speedup | TTFT | Parity (SHA) |
|---|---:|---:|---:|---:|---|
| `prose` | 141.0 | 113.5 | **1.24x** | - | **EXACT** (`e3b0c44298fc`) |
| `code` | 154.1 | 112.9 | **1.36x** | - | **EXACT** (`e3b0c44298fc`) |
| `structured` | 219.4 | 115.5 | **1.90x** | 0.05s | **EXACT** (`ee46d7e43576`) |
| `list` | 164.6 | 112.1 | **1.47x** | - | **EXACT** (`e3b0c44298fc`) |

*Parity note:* On `prose`, `code`, and `list`, NemoChonk spontaneously opens `[THINK]` even with `reasoning_effort: "none"` and stays inside `reasoning_content` at the 256-token cap, so the harness hashes an empty visible `content` string (`e3b0c44298fc`). Server-side 256-token stream SHA-256 digests in `server.log` confirmed identical raw token streams between drafted and undrafted runs across all 4 prompts (`prose`: `68ac677faf8d`, `code`: `71bf3ea27eb6`, `structured`: `d1363a2e4573`, `list`: `699f62733fd4`).

### built-in vision check

- **Built-in Vision Check**: **6/6 (100.0%)** | **119.6 tok/s** | 218 completion tokens | 1.8s total

| # | Case | Dimension | Expected | Result |
|---:|---|---|---|---|
| 1 | `color-shape` | Color and shape recognition | `red circle` | **PASS** (`red circle`, 97.8 tok/s, 0.18s, 18 tok) |
| 2 | `ocr-code` | Verbatim alphanumeric OCR | `CODE-4829` | **PASS** (`CODE-4829`, 37.3 tok/s, 0.13s, 5 tok) |
| 3 | `object-count` | Visual object counting | `5` | **PASS** (`5`, 171.0 tok/s, 0.66s, 113 tok) |
| 4 | `spatial-layout` | Spatial localization (left vs right) | `triangle` | **PASS** (`triangle`, 84.9 tok/s, 0.21s, 18 tok) |
| 5 | `multi-image-compare` | Multi-image OCR + arithmetic | `164` | **PASS** (`164`, 122.5 tok/s, 0.41s, 50 tok) |
| 6 | `chart-bar-max` | Chart / bar height comparison | `B` | **PASS** (`B`, 62.8 tok/s, 0.22s, 14 tok) |

### checks

| Check | Result |
|---|---|
| agentic-hermes | right; 6 replies, 4/4 trail modules read, 0 repeat reads, longest identical run 1, peak prompt 21392 tokens; turn1 11752 tok @ 5281.8 tok/s (2.225s), warm cache 88.6% (avg ttft 0.49s), 7.5 s |
| gsm8k | gsm8k (thinking off): 37/50 (74.0%); 0 errors, 1 cut, 171.3 tok/s (44s) |
| mmlu | mmlu (thinking off): 33/57 (57.9%, 57 subj x 1); 0 errors, 1 cut, 115.5 tok/s (23s) |
| prefill | 4396 tokens 6005.5 tok/s (0.732 s), 17486 tokens 6606.0 tok/s (2.647 s), 35022 tokens 6365.3 tok/s (5.502 s) |
| structured | 18/18 obey, drafted == plain 12/12; a bad regex -> 400 |
| tools | 3/5 tool cases right; failed named (calls ['book_flight', 'book_flight']); named/stream (calls ['book_flight', 'book_flight']) |

### 3D voxel diorama benchmarks (opt-in, `6c49255154` @ 1M vs `c6937527ce` @ 131K)

Live gallery & dossiers: [Voxel Modality Gallery](https://recipes.c21r.com/modalities/voxel/) | [Terraced Aqueduct Interactive 3D](https://recipes.c21r.com/voxel/nemochonk-nano-95b-mxfp4-m5/terraced-aqueduct-glasshouse.scene.html) ([Turntable](https://recipes.c21r.com/voxel/nemochonk-nano-95b-mxfp4-m5/terraced-aqueduct-glasshouse.turntable.png), [Run `20261218-042146-voxel`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-042146-voxel/)) | [Sunken Coral Metro Interactive 3D](https://recipes.c21r.com/voxel/nemochonk-nano-95b-mxfp4-m5/sunken-coral-metro.scene.html) ([Turntable](https://recipes.c21r.com/voxel/nemochonk-nano-95b-mxfp4-m5/sunken-coral-metro.turntable.png), [Run `20261218-042900-voxel-coral`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-042900-voxel-coral/))

![The Terraced Aqueduct & Botanical Glasshouse (NemoChonk-95B-A7B, thinking high, 32K budget)](https://recipes.c21r.com/voxel/nemochonk-nano-95b-mxfp4-m5/terraced-aqueduct-glasshouse.hero.png)

![The Sunken Coral Metro Station (NemoChonk-95B-A7B, thinking high, 32K budget)](https://recipes.c21r.com/voxel/nemochonk-nano-95b-mxfp4-m5/sunken-coral-metro.hero.png)

With stabilized `recipe-harness` voxel budgets (`6c49255154`, `1,048,576` context window, `mode=both`, `reasoning_effort=auto`, `thinking_budget=32768`, `thinking_max_tokens=65536`, `direct_max_tokens=32768` with `thinking_budget=1` capping spontaneous `[THINK]` in direct mode, `max_repairs=2`, `seed=42`), **all 4/4 modes finished and rendered all 8 turntable angles on the first shot (`0` repairs, `14m24s` total)**, and **both `thinking` runs passed the strict `0`-duplicate / `0`-coplanar gate**:

| Scene | Mode / Config | Status | Themes | Tokens | Reasoning chars | Finish | Dup / Cop / Z-Fight | Orbit Delta | Decode tok/s | MTP-3 Accept |
|---|---|---|---:|---:|---:|---|---|---:|---:|---:|
| `terraced-aqueduct-glasshouse` | `direct` (`none`, `tb=1`) | **FAIL** (rendered) | `6/6` | 12,527 | 0 | `stop` | `16 / 108 / 0 px` | 22.7 | 156.2 | 75.5% |
| `terraced-aqueduct-glasshouse` | `thinking` (`high`, `tb=32K`) | **PASS** (1st shot) | `6/6` | 41,917 | 115,908 | `stop` | `0 / 0 / 20 px` | 44.0 | 122.9 | 61.2% |
| `sunken-coral-metro` | `direct` (`none`, `tb=1`) | **FAIL** (rendered) | `6/6` | 10,588 | 0 | `stop` | `93 / 98 / 343 px` | 35.4 | 146.0 | 71.4% |
| `sunken-coral-metro` | `thinking` (`high`, `tb=32K`) | **PASS** (1st shot) | `6/6` | 44,742 | 113,905 | `stop` | `0 / 0 / 0 px` | 34.5 | 127.8 | 65.2% |

- **`terraced-aqueduct-glasshouse` (`20261218-042146-voxel`, `thinking`):** `10,471` voxel instances, `125,652` triangles (`62,826` audited faces), `15` procedural canvas textures, `735` unique colors, `0` duplicate cells, `0` coplanar pairs, `20 px` max z-fighting (threshold `32 px`), `341.1s` generation (`sha=a666589a1ad2`). Raw `direct` render (`7,791` instances, `80.3s`, `sha=8a9917476e22`) is also published side-by-side at [direct scene](https://recipes.c21r.com/voxel/nemochonk-nano-95b-mxfp4-m5/terraced-aqueduct-glasshouse.direct.scene.html).
- **`sunken-coral-metro` (`20261218-042900-voxel-coral`, `thinking`):** `6,796` voxel instances, `81,552` triangles (`40,776` audited faces), `34` procedural canvas textures, `164` unique colors, `0` duplicate cells, `0` coplanar pairs, `0 px` max z-fighting, `350.0s` generation (`sha=d9e130b6e49f`). Raw `direct` render (`7,166` instances, `72.6s`, `sha=8871e5137bf6`) is published side-by-side at [direct scene](https://recipes.c21r.com/voxel/nemochonk-nano-95b-mxfp4-m5/sunken-coral-metro.direct.scene.html) (with [z-fighting heatmap](https://recipes.c21r.com/voxel/nemochonk-nano-95b-mxfp4-m5/sunken-coral-metro.direct.zfight-heatmap.png)).

*Prior runs:* On `6c49255154` at `49K` budget before the non-throwing `setVoxel` prompt fix, [Terraced Aqueduct (`20261218-030919-voxel-high`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-030919-voxel-high/) aborted on a self-thrown `Duplicate voxel rejected: -14,7,14` inside `setVoxel` and [Sunken Coral Metro (`20261218-031827-voxel-coral-high`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-031827-voxel-coral-high/) missed the strict gate by `1` duplicate cell (`-1,4,11`). On `c6937527ce` (`131,072` context, before `thinking_budget`), [Terraced Aqueduct (`20261218-004619-voxel`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-004619-voxel/) and [Sunken Coral Metro (`20261218-005933-voxel-coral`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-005933-voxel-coral/) both hit `finish=length` at `32,768` (`direct`) and `65,536` (`thinking`) tokens without emitting HTML.

## Known Caveats

- **Tools `3/5` (`named` and `named/stream`):** Both cases returned two calls `['book_flight', 'book_flight']` because upstream TensorFold defaults to `parallel_tool_calls: true` and the model emitted a second call to the same named tool. Both single-call, required, and named-with-thinking tool cases passed, and structured output passed `18/18` (`12/12` drafted == plain).
- **JPEG inputs (`--vision`):** PNG and WebP decode out of the box (PNG is built in; WebP uses `libwebpdecoder.3.dylib`). Upstream TensorFold `tf.picture` strictly pins `libjpeg-turbo 3.1.4.1` for `libturbojpeg.0.dylib` (newer Homebrew `3.2.1` is refused so pixel decoding stays exact). To enable JPEG images, build or install `libjpeg-turbo 3.1.4.1` and export `TENSORFOLD_LIBTURBOJPEG=/path/to/libturbojpeg.0.dylib` before running `serve_target.sh`.

## License

- **Recipe scripts, configs, and documentation:** [MIT License](LICENSE) (Copyright 2026 Christian Antkow).
- **Model weights (`mistralai/NemoChonk-Nano-95B-A7B-Preview`):** [Mistral 5 Ecosystem Open-Weight License](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview/blob/734979ee6f2e51b194a223139ce58b00f7a6dde2/LICENSE.md) (modified MIT; requires a separate commercial license for Model-as-a-Service businesses or entities exceeding USD 1 billion in aggregate annual revenue).
- **TensorFold patches:** Published under the license of the upstream [TensorFold](https://github.com/ashhart/TensorFold) repository.
