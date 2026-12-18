# Mistral 5 Nano Preview (NemoChonk-95B-A7B MXFP4 + MTP-3 + Pixtral Vision, 1M Context) on Apple M5 Ultra

![Mistral 5 Nano Preview (NemoChonk) on Apple M5 Ultra](social-card.png)

**[Live Telemetry Dossier (`20261218-011629-logic`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-011629-logic/)** | **[1M Prefill Sweep (`20261218-012002-prefill-1m`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-012002-prefill-1m/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/)** | **[PR Code & Diff (`feat/nemochonk-metal`)](docs/PR.md)** | **[Browse Source (`25` files)](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&dir=source)** | **[Download `.tar.gz`](https://recipes.c21r.com/archives/nemochonk-nano-95b-mxfp4-m5-ultra.tar.gz)**

Official [`mistralai/NemoChonk-Nano-95B-A7B-Preview`](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) checkpoint (**95B total / 7B active**, MXFP4 routed experts + BF16 dense/attention/shared/embed/head, `58.98 GiB` on disk, no re-quantization required) running natively on **Apple M5 Ultra** via TensorFold Metal 4 NAX (`mistral5` family, `c6937527ce` on `feat/nemochonk-metal`) with **1M (`1,048,576`) native context**, **MTP-3 speculative decoding**, **30-layer Pixtral vision**, **xgrammar structured output**, **Tekken v15** tokenizer/renderer, and **`--no-thinking` default** (`76.58 GiB` total Metal residency at 1M; `66.30 GiB` at 131K for 96 GB Macs).

## Headline Results (`20261218-011629-logic` @ 1M vs `96e447ac05` Baseline)

Comparing the prior text-only `xgrammar` run (`20261217-225815-logic`, commit `96e447ac05`, 131K, no MTP-3, no vision) against the full 1M-context qualification (`20261218-011629-logic`, commit `c6937527ce`, MTP-3 + Pixtral vision, `TF_M5_Q8=1`, `1,048,576` window):

| Metric | Text-Only Baseline (`96e447ac05`) | Full 1M + MTP-3 + Vision (`c6937527ce`) | Delta |
|---|---:|---:|---:|
| **Speculative drafted (avg)** | - | **`179.9 tok/s`** | **`1.55x`** vs `116.2` plain (`4/4` exact) |
| **Peak structured decode (256 tok)** | - | **`222.9 tok/s`** | **`1.88x`** vs `118.5` plain |
| **Verify round latency** | - | **`12.0 ms/rnd`** | `2.15 tok/rnd`, `55%` acc (`544/986`) |
| **Logic (thinking off, 16K)** | `10/10` (`115.3 tok/s`) | **`10/10` (`180.3 tok/s`)** | **`+56.4%`** (peak `212.9` on `scheduling-csp`) |
| **Logic (thinking on, 50K)** | `10/10` (`115.5 tok/s`) | **`10/10` (`174.5 tok/s`)** | **`+51.1%`** (`0` cut, `0` leaks) |
| **GSM8K-50 (thinking off)** | `38/50` (`113.0 tok/s`, `72s`) | **`39/50` (`190.7 tok/s`, `43s`)** | **`+68.8%`** tok/s |
| **MMLU-57 (thinking off)** | `34/57` (`102.5 tok/s`, `27s`) | **`34/57` (`140.3 tok/s`, `20s`)** | **`+36.9%`** tok/s |
| **Prefill (4.4K / 17.6K / 35.0K)** | `6,900 / 7,041 / 6,888 tok/s` | **`6,621 / 6,833 / 6,694 tok/s`** | `-4.0% / -2.9% / -2.8%` (MTP absorb) |
| **1M Cold Prefill (`1,023,766` tok)** | - | **`1,971.0 tok/s`** (`519.4s`) | `65%` free RAM idle & busy |
| **1M NIAH Recall (50% depth)** | - | **`4/4 (100%)`** | `131K / 262K / 525K / 1,008K` exact |
| **Structured (`xgrammar`)** | `18/18` (`107.7 tok/s`) | **`18/18` (`153.6 tok/s`)** | **`+42.6%`**, `drafted == plain 12/12` |
| **Tools** | `3/5` (`107.6 tok/s`) | **`3/5` (`193.6 tok/s`)** | **`+79.9%`** (see note below) |
| **Built-in Vision** | not enabled | **`6/6 (100.0%)`** | `124.6 tok/s` (`1.7s` total) |
| **Hermes Agentic** | PASS (`20.9s`) | **PASS (`18.1s`)** | **`-13.4%`** wall time (`4/4` files) |

*(Binary SHA-256 `ae9711a9b3b24958bb9aac724152580facd68a661b6cce1ba5a64ededfc5a361`, commit `c6937527ce`. Earlier 131K run [`20261218-000030-logic`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-000030-logic/) ran the identical binary at `131,072` context and `66.30 GiB`.)*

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

## Engine & PR Patch Highlights (`c6937527ce`)

See the dedicated **[PR Patch & Diff page](docs/PR.md)** for the 4 individual `git format-patch` files, the combined `456 KB` unified diff (`patches/feat-nemochonk-metal.diff`), `SHA256SUMS.txt`, all 25 added/modified TensorFold source files (`source/`), and `git am` / `git apply` instructions against upstream `ashhart/TensorFold@c44436b7a5`.

- **MTP-3 speculative decoding:** Exact `M=1..4` batched verification, deferred `keepSlot` rollback blit inside the next `forwardSlotEx` command buffer, post-norm `h` for both `d=0` and `d>=1`, and a lossless draft-only `group-32` Q4 `lm_head` (`m5_q4_quant` / `m5_q4_mv_f32_c1`) running at `0.417-0.431 ms` (`1,052-1,086 GB/s`) for the `262K` vocab.
- **Bit-exact parity (`tf-m5-bench --verify`):** `max_abs=0.000e0` on both `TF_M5_Q8=1` and `TF_M5_Q8=0` across `short`, `rollback` (`keep=1..3`), `cross128`, `cross2048`, and `15x cross2048_repeat` (after deterministic prefix-sum compaction in `m5_dsa_topk` and separate `threadgroup float tgv[8]` variance storage in `m5_layernorm`). Set `TF_M5_Q8=0` if you want pure BF16 decode with zero target-weight quantization.
- **Pixtral 30-layer ViT (`--vision`):** Metal 4 NAX FlashAttention (`m5_vis_attn_nax`), `2x2` channel-first `patch_merger`, `gelu_tanh`, `[IMG]`/`[IMG_BREAK]`/`[IMG_END]` row pieces, `m5_scatter_vis_wide`, and v15 template single-trailing-image reordering. 30-layer NAX vs fallback (`12x12` = 144 patches): `max_abs=0.02734`, `rel_rmse=0.02598`, `nonfinite=0`. Median encode latency on M5 Ultra: `336x336` (`576 -> 144 tok`) `24.3 ms`, `896x896` (`4,096 -> 1,024 tok`) `271.4 ms`, `1540x1540` (`12,100 -> 3,025 tok`) `1,749.5 ms`. Vision + MTP-3 greedy parity verified `exact=True` on `object-count` (`113` tok) and `multi-image-compare` (`50` tok).
- **Default `--no-thinking`:** Thinking is off unless the request explicitly enables it via `chat_template_kwargs.enable_thinking` (or `reasoning_effort`). Verified live: omitted -> `'4'` with `reasoning=''`; explicit `enable_thinking: true` -> `'391'` with `274` reasoning chars.

## Quick Start

### 1. Clone Recipe & Build TensorFold Native (Zig 0.17.0, macOS Metal 4)

```bash
git clone https://recipes.c21r.com/git/nemochonk-nano-95b-mxfp4-m5-ultra.git
git clone --branch feat/nemochonk-metal --single-branch https://recipes.c21r.com/git/TensorFold.git ~/github/TensorFold-nemochonk
cd ~/github/TensorFold-nemochonk
git checkout c6937527ce097c9889002a49d41ee63b0017b6ea
zig build native -Doptimize=ReleaseFast
```

*(Hosted directly on `recipes.c21r.com` over public Git Smart HTTP; no GitHub account or token is required. You can also clone upstream `https://github.com/ashhart/TensorFold.git` at `c44436b7a5` and apply the bundled patches from `patches/`, or browse all 25 modified/added source files directly under `source/`.)*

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

*(Non-loopback binds on `0.0.0.0` require `TENSORFOLD_API_KEY` via `Authorization: Bearer` or `x-api-key`. Default `CONTEXT=1048576` uses `76.58 GiB` Metal residency; on 96 GB Macs, pass `CONTEXT=131072` for `66.30 GiB` or raise `iogpu.wired_limit_mb` to at least `81920`.)*

### 5. Boot on Startup (macOS `LaunchDaemon`)

Copy [`launchd/com.tensorfold.nemochonk-mxfp4.daemon.example.plist`](launchd/com.tensorfold.nemochonk-mxfp4.daemon.example.plist) to `/Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist`, replace `YOUR_USER` and `YOUR_API_KEY`, and install it owned by `root:wheel` with mode `600`:

```bash
sudo cp launchd/com.tensorfold.nemochonk-mxfp4.daemon.example.plist /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
sudo chown root:wheel /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
sudo chmod 600 /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
sudo launchctl enable system/com.tensorfold.nemochonk-mxfp4
sudo launchctl bootstrap system /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
```

## Qualification (`recipe-harness` Run `20261218-011629-logic` @ 1M Context)

Full scrubbed transcripts and summaries are archived in [`evidence/20261218-011629-logic/`](evidence/20261218-011629-logic/), [`evidence/20261218-012002-prefill-1m/`](evidence/20261218-012002-prefill-1m/), and [`evidence/niah-1m-20261218.json`](evidence/niah-1m-20261218.json).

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

Live interactive results (side-by-side Before/After replies and full Chain of Thought): [10-Question Logic Gate](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/) | [Run `20261218-011629-logic` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-011629-logic/)

- **Thinking Off** (`max_tokens=16,384`): **10/10 (100.0%)** | **180.3 tok/s** | 8,617 completion tokens | 47.8s total | 0 truncated
- **Thinking On** (`max_tokens=50,176`): **10/10 (100.0%)** | **174.5 tok/s** | 7,537 completion tokens | 24,605 reasoning chars | 43.2s total | 0 truncated | 0 `<think>` leaks

| # | Question | Dimension | Ground Truth | Thinking Off | Thinking On | Delta | Trace |
|---:|---|---|---:|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 169.9 tok/s, 27.70s, 4,706 tok) | **PASS** (`3`, 167.6 tok/s, 24.32s, 4,075 tok, 15,699c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/river-capacity/) |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 25.6 tok/s, 0.08s, 2 tok) | **PASS** (`C`, 162.7 tok/s, 1.46s, 238 tok, 888c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/syllogism/) |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 202.7 tok/s, 3.79s, 768 tok) | **PASS** (`Bob`, 185.2 tok/s, 2.35s, 435 tok, 1,208c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/knights-knaves/) |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 212.9 tok/s, 3.40s, 724 tok) | **PASS** (`Delta`, 188.6 tok/s, 2.46s, 465 tok, 1,248c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/scheduling-csp/) |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 180.5 tok/s, 1.42s, 257 tok) | **PASS** (`25`, 189.6 tok/s, 1.16s, 219 tok, 529c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/bayes-base-rate/) |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 193.0 tok/s, 1.31s, 252 tok) | **PASS** (`23`, 188.3 tok/s, 1.65s, 310 tok, 667c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/state-tracking/) |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 202.7 tok/s, 1.71s, 347 tok) | **PASS** (`68`, 205.2 tok/s, 2.83s, 580 tok, 1,087c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/code-trace/) |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 177.0 tok/s, 4.52s, 800 tok) | **PASS** (`21`, 157.1 tok/s, 3.60s, 565 tok, 1,897c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/adversarial-pigeonhole/) |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 210.5 tok/s, 1.82s, 384 tok) | **PASS** (`58`, 197.8 tok/s, 2.07s, 410 tok, 665c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/modular-crt/) |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 185.2 tok/s, 2.04s, 377 tok) | **PASS** (`100`, 183.8 tok/s, 1.31s, 240 tok, 717c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/dedup-invariant/) |

### speculative decoding (drafted vs undrafted)

- **Speculative Decoding**: Drafted **179.9 tok/s** vs Undrafted **116.2 tok/s** (**1.55x** speedup) | Greedy parity **4/4** exact | Engine **2.15 tok/round**, 55% accepted

| Domain | Drafted (tok/s) | Undrafted (tok/s) | Speedup | TTFT | Parity (SHA) |
|---|---:|---:|---:|---:|---|
| `prose` | 152.7 | 115.5 | **1.32x** | - | **EXACT** (`e3b0c44298fc`) |
| `code` | 180.2 | 115.1 | **1.57x** | - | **EXACT** (`e3b0c44298fc`) |
| `structured` | 222.9 | 118.5 | **1.88x** | 0.06s | **EXACT** (`fa111d7ef0bc`) |
| `list` | 163.8 | 115.9 | **1.41x** | - | **EXACT** (`e3b0c44298fc`) |

*Parity note:* On `prose`, `code`, and `list`, NemoChonk spontaneously opens `[THINK]` even with `reasoning_effort: "none"` and stays inside `reasoning_content` at the 256-token cap, so the harness hashes an empty visible `content` string (`e3b0c44298fc`). Server-side 256-token stream SHA-256 digests in `server.log` confirmed identical raw token streams between drafted and undrafted runs across all 4 prompts (and identical to the 131K run: `prose`: `bc24925f98e0`, `code`: `5c4053f3eaf1`, `structured`: `c855a4f782a0`, `list`: `c6bb8d8973ce`).

### built-in vision check

- **Built-in Vision Check**: **6/6 (100.0%)** | **124.6 tok/s** | 214 completion tokens | 1.7s total

| # | Case | Dimension | Expected | Result |
|---:|---|---|---|---|
| 1 | `color-shape` | Color and shape recognition | `red circle` | **PASS** (`red circle`, 97.8 tok/s, 0.18s, 18 tok) |
| 2 | `ocr-code` | Verbatim alphanumeric OCR | `CODE-4829` | **PASS** (`CODE-4829`, 43.5 tok/s, 0.12s, 5 tok) |
| 3 | `object-count` | Visual object counting | `5` | **PASS** (`5`, 172.3 tok/s, 0.66s, 113 tok) |
| 4 | `spatial-layout` | Spatial localization (left vs right) | `triangle` | **PASS** (`triangle`, 74.1 tok/s, 0.19s, 14 tok) |
| 5 | `multi-image-compare` | Multi-image OCR + arithmetic | `164` | **PASS** (`164`, 127.9 tok/s, 0.39s, 50 tok) |
| 6 | `chart-bar-max` | Chart / bar height comparison | `B` | **PASS** (`B`, 76.5 tok/s, 0.18s, 14 tok) |

### checks

| Check | Result |
|---|---|
| agentic-hermes | right; 6 replies, 4/4 trail modules read, 0 repeat reads, longest identical run 1, peak prompt 21408 tokens; turn1 11754 tok @ 6288.9 tok/s (1.869s), warm cache 0.0% (avg ttft 2.68s), 18.1 s |
| gsm8k | gsm8k (thinking off): 39/50 (78.0%); 0 errors, 1 cut, 190.7 tok/s (43s) |
| mmlu | mmlu (thinking off): 34/57 (59.6%, 57 subj x 1); 0 errors, 1 cut, 140.3 tok/s (20s) |
| prefill | 4396 tokens 6620.5 tok/s (0.664 s), 17554 tokens 6833.0 tok/s (2.569 s), 35045 tokens 6694.4 tok/s (5.235 s) |
| structured | 18/18 obey, drafted == plain 12/12; a bad regex -> 400 |
| tools | 3/5 tool cases right; failed named (calls ['book_flight', 'book_flight']); named/stream (calls ['book_flight', 'book_flight']) |

### 3D voxel diorama benchmarks (opt-in, `c6937527ce`)

Live gallery & dossiers: [Voxel Modality Gallery](https://recipes.c21r.com/modalities/voxel/) | [Terraced Aqueduct Run (`20261218-004619-voxel`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-004619-voxel/) | [Sunken Coral Metro Run (`20261218-005933-voxel-coral`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-005933-voxel-coral/)

Both scenes were run unmodified with `recipe-harness` (`--plan voxel` and `--plan voxel-coral`, `mode=both`, `direct_max_tokens=32768`, `thinking_budget=24576`, `thinking_max_tokens=65536`, `seed=42`). All four runs are recorded raw (`0/2` FAIL on each scene; `0` dup/coplanar/z-fight in the overview summary reflects no rendered scene):

| Scene | Mode | Status | Tokens | Reasoning chars | Finish | Decode tok/s | MTP-3 Accept |
|---|---|---|---:|---:|---|---:|---:|
| `terraced-aqueduct-glasshouse` | `direct` | **FAIL** | 32,768 | 103,862 | `length` (no HTML) | 137.1 | 68.0% |
| `terraced-aqueduct-glasshouse` | `thinking` | **FAIL** | 65,536 | 214,182 | `length` (no HTML) | 118.3 | 61.2% |
| `sunken-coral-metro` | `direct` | **FAIL** | 32,768 | 102,763 | `length` (no HTML) | 137.3 | 67.2% |
| `sunken-coral-metro` | `thinking` | **FAIL** | 65,536 | 220,490 | `length` (no HTML) | 118.0 | 60.7% |

*Why all 4 runs hit `finish=length`:* Mistral 5 Nano Preview is a reasoning model whose documented effort tiers are `low`, `high`, and `max`. Every generation stayed coherent through the full token cap (no repetition loop or garbage, actively checking voxel AABBs and camera math), but remained inside `[THINK]` without emitting `[/THINK]` or HTML because (1) `"reasoning_effort": "none"` is a soft template hint that the model still overrides on long, multi-constraint prompts, and (2) `mistral5_metal.zig` currently advertises `thinking_budget = false`, so the `24,576`-token thinking budget in `plans/voxel*.toml` was not enforced.

## Known Caveats

- **Tools `3/5` (`named` and `named/stream`):** Both cases returned two calls `['book_flight', 'book_flight']` because upstream TensorFold defaults to `parallel_tool_calls: true` and the model emitted a second call to the same named tool. Both single-call, required, and named-with-thinking tool cases passed, and structured output passed `18/18` (`12/12` drafted == plain).
- **JPEG inputs (`--vision`):** PNG and WebP decode out of the box (PNG is built in; WebP uses `libwebpdecoder.3.dylib`). Upstream TensorFold `tf.picture` strictly pins `libjpeg-turbo 3.1.4.1` for `libturbojpeg.0.dylib` (newer Homebrew `3.2.1` is refused so pixel decoding stays exact). To enable JPEG images, build or install `libjpeg-turbo 3.1.4.1` and export `TENSORFOLD_LIBTURBOJPEG=/path/to/libturbojpeg.0.dylib` before running `serve_target.sh`.

## License

- **Recipe scripts, configs, and documentation:** [MIT License](LICENSE) (Copyright 2026 BobClawblaw).
- **Model weights (`mistralai/NemoChonk-Nano-95B-A7B-Preview`):** [Mistral 5 Ecosystem Open-Weight License](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview/blob/734979ee6f2e51b194a223139ce58b00f7a6dde2/LICENSE.md) (modified MIT; requires a separate commercial license for Model-as-a-Service businesses or entities exceeding USD 1 billion in aggregate annual revenue).
- **TensorFold patches:** Published under the license of the upstream [TensorFold](https://github.com/ashhart/TensorFold) repository.
