# Mistral 5 Nano Preview (NemoChonk-95B-A7B MXFP4 + MTP-3 + Pixtral Vision, 1M Context) on Apple M5 Ultra

![Mistral 5 Nano Preview (NemoChonk) on Apple M5 Ultra](social-card.png)

**[Live Telemetry Dossier (`20261219-073001-logic`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-073001-logic/)** | **[1M Prefill Sweep (`20261219-073346-prefill-1m`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-073346-prefill-1m/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/)** | **[PR Code & Diff (`feat/nemochonk-metal`)](docs/PR.md)** | **[Browse Source (`55` files)](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&dir=source)** | **[Download `.tar.gz`](https://recipes.c21r.com/archives/nemochonk-nano-95b-mxfp4-m5-ultra.tar.gz)**

Official [`mistralai/NemoChonk-Nano-95B-A7B-Preview`](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) checkpoint (**95B total / 7B active**, MXFP4 routed experts + BF16 dense/attention/shared/embed/head, `58.98 GiB` on disk, no re-quantization required) running natively on **Apple M5 Ultra** via TensorFold Metal 4 NAX (`mistral5` family, `425299932d` on `feat/nemochonk-metal`) with **1M (`1,048,576`) native context**, **multi-TG parallel 1M DSA radix top-k (`162.5 tok/s` decode and `2,913.9 tok/s` prefill at 1M)**, **affine Q4a/Q8 decode (`TF_M5_Q4=1`) + `65K` Q4a draft shortlist**, **MTP-3 + `copy_drafts` speculative decoding (`M=1..16` bit-exact)**, **30-layer Pixtral vision**, **xgrammar structured output**, **prompt caching with warm turns (`--prompt-cache-gib 16`)**, **optional-reasoning `thinking_budget`**, **Tekken v15** tokenizer/renderer, and **`--no-thinking` default** (`75.41 GiB` base Metal residency at 1M + `16 GiB` prompt cache; `65.10 GiB` base at 131K for 96 GB Macs).

## Headline Results (`20261219-073001-logic` & `20261219-073346-prefill-1m` @ 1M vs Prior `6c49255154`)

Comparing the prior 1M qualification (`20261218-025800-logic` on `6c49255154`, `TF_M5_Q8=1`, `M=1..4` verify) against the current 1M qualification (`20261219-073001-logic` and `20261219-073346-prefill-1m` on `425299932d`, `TF_M5_Q4=1`, `TF_M5_DRAFT_VOCAB=65536`, `TF_METAL4_SPIN_US=2000`, `TF_ADAPTIVE_DEPTH=1`, `TF_INDEXED_SUFFIX=1`, `TF_SUFFIX_VOTE=1`, `M=1..16` verify + `copy_drafts`, multi-TG 1M DSA top-k):

| Metric | Prior 1M (`6c49255154`, Q8) | Current 1M (`425299932d`, Q4a + 1M DSA) | Delta |
|---|---:|---:|---:|
| **1M Decode (`1,023,681` tok)** | `30.9 tok/s` (`c6937527ce`) | **`162.5 tok/s`** (`4/4` MTP accept) | **`5.26x`** faster at 1M |
| **1M Cold Prefill (`1,023,681` tok)** | `1,971.0 tok/s` (`519.4s`) | **`2,913.9 tok/s` (`351.3s`)** | **`+47.8%`** (`-168.1s`) |
| **Speculative wall-clock (avg 4 cases)** | `169.8 tok/s` vs `113.5` plain (`1.50x`) | **`205.3 tok/s` vs `142.4` plain (`1.44x`)** | **`+20.9%`** drafted / **`+25.5%`** plain (`4/4` exact) |
| **Peak structured decode (256 tok)** | `219.4 tok/s` (`1.90x`) | **`244.5 tok/s` (`234.2` wall)** | **`+11.4%`** (`1.63x` vs `149.6` plain) |
| **Logic (thinking off, 16K)** | `10/10` (`175.3 tok/s`, `33.1s`) | **`10/10` (`200.4 tok/s`, peak `278.3` on `code-trace`)** | **`10/10`** (`+14.3%` tok/s) |
| **Logic (thinking on, 50K)** | `10/10` (`168.4 tok/s`, `35.5s`) | **`10/10` (`196.8 tok/s`, `26.5s`)** | **`10/10`** (`+16.9%` tok/s, `0` cut, `0` leaks) |
| **GSM8K-50 (thinking off)** | `37/50` (`74.0%`, `171.3 tok/s`, `44s`) | **`40/50` (`80.0%`, `230.1 tok/s`, `40s`)** | **`+34.3%`** tok/s, **`+6.0%`** acc |
| **MMLU-57 (thinking off)** | `33/57` (`57.9%`, `115.5 tok/s`, `23s`) | **`37/57` (`64.9%`, `146.1 tok/s`, `22s`)** | **`+26.5%`** tok/s, **`+7.0%`** acc |
| **Hermes Agentic** | PASS (`7.5s`, `88.6%` cache, `0.49s` TTFT) | **PASS (`6.5s`, `88.6%` cache, `0.43s` TTFT)** | **`-13.3%`** wall time |
| **Prefill (4.4K / 17.5K / 35.0K)** | `6,006 / 6,606 / 6,365 tok/s` | **`6,303 / 7,024 / 6,856 tok/s`** | **`+6.3%` to `+7.7%`** |
| **Structured (`xgrammar`)** | `18/18` (`150.3 tok/s`) | **`18/18` (`176.9 tok/s`)** | **`+17.7%`** (`drafted == plain 12/12`) |
| **Tools** | `3/5` (`174.4 tok/s`) | **`3/5` (`197.9 tok/s`)** | **`+13.5%`** (same duplicate-call note below) |
| **Built-in Vision** | `6/6` (`119.6 tok/s`, `1.8s`) | **`6/6` (`142.2 tok/s`, `1.7s`)** | **`+18.9%`** (`100.0%`) |
| **Base Metal Residency (1M)** | `76.58 GiB` | **`75.41 GiB`** (loaded in `9.1s`) | **`-1.17 GiB`** |

*(Binary SHA-256 `32a9ac7ef483b8585034f9642bba37c06bee4ef6aba09c24a0c4c5fe6388c206`, commit `425299932d`. Prior 1M runs [`20261218-025800-logic`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-025800-logic/) ran `6c49255154`, [`20261218-011629-logic`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-011629-logic/) and [`20261218-012002-prefill-1m`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-012002-prefill-1m/) ran `c6937527ce`, and 131K run [`20261218-000030-logic`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-000030-logic/) ran `92543f85dc`.)*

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
- **Metal memory (`1` stream, `TF_M5_Q4=1`, `TF_M5_DRAFT_VOCAB=65536`, `mtp=3`, `vision=on`):** **`75.41 GiB`** at `1,048,576` context (loaded in `9.1s`; or **`65.10 GiB`** at `131,072` context via `CONTEXT=131072`; opt-in `TF_M5_IK_Q8=1` saves another `~1.36 GiB` at 1M):
  - `53.94 GiB` base aligned Metal weights (MXFP4 routed experts + BF16 backbone/embed/head)
  - `1.74 GiB` MTP-3 drafter (`mtp_layers.0`, `depth=3`, DSA `topk=2048`)
  - `3.11 GiB` Pixtral 30-layer ViT + `2x2` `patch_merger` (`58.79 GiB` total weights)
  - `2.93 GiB` on-the-fly affine Q4a/Q8 decode weights (`group-32` affine Q4a dense projections + `group-64` Q8 target `lm_head`/router `gate`/`w_db`/`wk`/`wq_b` + `65K` affine Q4a draft-only `lm_head`; BF16 retained for NAX prefill)
  - `11.71 GiB` recurrent/KV state at 1M (`4.00 GiB` K + `4.00 GiB` V + `2.00 GiB` indexer K + `1.25 GiB` MTP KV/IK + 16-row verify GDP/conv history)
  - `1.98 GiB` scratch buffers at 1M (including `0.50 GiB` `dsa_scores`, parallel top-k scratch, and `0.71 GiB` vision scratch for up to `12,100` patches / `1540x1540`)

## Engine & PR Patch Highlights (`425299932d`)

See the dedicated **[PR Patch & Diff page](docs/PR.md)** for the 8 individual `git format-patch` files, the combined `579 KB` unified diff (`patches/feat-nemochonk-metal.diff`), `SHA256SUMS.txt`, all 55 added/modified TensorFold source files (`source/`), and `git am` / `git apply` instructions against upstream `ashhart/TensorFold@c44436b7a5`.

- **1M-Context DSA Parallel Radix Top-K & Multi-Row Scores (`metal_dsa_long.metal`, 100% lossless):** Multi-TG deterministic parallel radix top-k (`m5_dsa_topk_init/hist/pick/count/emit` for `kv_len > 8192`) and shared-`ik_cache` multi-row scores (`m5_dsa_scores_r4/r8` with an unrolled `n_heads == 4` fast path) cut 1M DSA from `8.98 ms` to `0.74 ms` (`M=1`, **12.1x**) and `1.18 ms` (`M=4`, **7.7x**) per layer with `exact=true mm=0`. Drives 1M decode from `30.9 tok/s` to **`162.5 tok/s` (5.26x)** and 1M cold prefill from `1,971 tok/s` (`519.4s`) to **`2,913.9 tok/s` (`351.3s`, +47.8%)**. Opt-in `TF_M5_IK_Q8=1` quantizes `ik_cache` to INT8 + FP32 scale while keeping K/V exact BF16 (`~1.36 GiB` savings at 1M).
- **16-Row Verify Windows, `copy_drafts = true`, & Draft Shortlist:** Raises `max_verify_rows` from `4` to `16` with `tg.y`-tiled multi-row BF16/Q8/Q4/Q4a GEMV and `tile_m = 4` verify MXFP4 routing, enabling `copy_drafts = true` (`TF_ADAPTIVE_DEPTH=1`, `TF_INDEXED_SUFFIX=1`, `TF_SUFFIX_VOTE=1`) with calibrated `win_costs[1..16]`. Draft-only affine Q4a `lm_head` shortlist (`TF_M5_DRAFT_VOCAB=65536`, `0` = full `262K`) runs at **`0.104 ms` (`1,205 GB/s`)** instead of `0.42 ms`.
- **Affine Q4a/Q8 Decode Backbone (`TF_M5_Q4=1`) & `c2` GEMV:** On-the-fly `group-32` affine Q4a (`metal_linear_q4a.metal`, `half2` scale+min) for dense projections while keeping target `lm_head`, router `gate`, `w_db`, `wk`, and `wq_b` in `group-64` Q8, plus `M=1` `c2` GEMV for large BF16-output projections and `K % 64 == 0` Q8 alignment (quantizing Nano `up_proj` `K=768`). Set `TF_M5_Q4=0 TF_M5_Q8=1` for all-Q8 decode (`~122 tok/s` plain / `~183 tok/s` drafted) or `TF_M5_Q4=0 TF_M5_Q8=0` for pure BF16 decode.
- **Bit-exact parity (`tf-m5-bench --verify` & `--long`):** `max_abs=0.000e0` across `M=1..16`, deferred rollback (`keep=1, 3, 7, 15`), `short`, `cross128`, `cross2048`, and `15x cross2048_repeat` on Q8 (`TF_M5_Q8=1`), affine Q4a (`TF_M5_Q4=1`), and symmetric `q4_aggr` (`TF_M5_Q8=5`), plus `mm=0` across `16K/262K/1M` on `--long` (both BF16 and INT8 `ik_cache`).
- **Pixtral 30-layer ViT (`--vision`):** Metal 4 NAX FlashAttention (`m5_vis_attn_nax`), `2x2` channel-first `patch_merger`, `gelu_tanh`, `[IMG]`/`[IMG_BREAK]`/`[IMG_END]` row pieces, `m5_scatter_vis_wide`, and v15 template single-trailing-image reordering. Median encode latency on M5 Ultra: `336x336` (`576 -> 144 tok`) `23.5 ms`, `896x896` (`4,096 -> 1,024 tok`) `261.5 ms`, `1540x1540` (`12,100 -> 3,025 tok`) `1,685.0 ms`.
- **Default `--no-thinking`, `thinking_budget`, & Prompt Caching (`--prompt-cache-gib 16`):** Thinking is off unless explicitly requested; `think_start`-gated `thinking_budget` arms only when `[THINK]` is emitted at token 0. GPU blit snapshots copy GDP `ssm`/`conv`, 8 full-attention KV/indexer prefixes (including `ik_scale` when `TF_M5_IK_Q8=1`), and MTP KV/indexer prefixes, achieving **`88.6%` warm cache** and **`6.5s`** wall time on multi-turn `agentic-hermes`.

## Quick Start

### 1. Clone Recipe & Build TensorFold Native (Zig 0.17.0, macOS Metal 4)

```bash
git clone https://recipes.c21r.com/git/nemochonk-nano-95b-mxfp4-m5-ultra.git
git clone --branch feat/nemochonk-metal --single-branch https://recipes.c21r.com/git/TensorFold.git ~/github/TensorFold-nemochonk
cd ~/github/TensorFold-nemochonk
git checkout 425299932d5b50ba7fdc1ef261ecba7c98726639
zig build native -Doptimize=ReleaseFast
```

*(Hosted directly on `recipes.c21r.com` over public Git Smart HTTP; no GitHub account or token is required. You can also clone upstream `https://github.com/ashhart/TensorFold.git` at `c44436b7a5` and apply the bundled patches from `patches/`, or browse all 55 modified/added source files directly under `source/`.)*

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

*(Non-loopback binds on `0.0.0.0` require `TENSORFOLD_API_KEY` via `Authorization: Bearer` or `x-api-key`. Default `CONTEXT=1048576` uses `75.41 GiB` base Metal residency plus `PROMPT_CACHE_GIB=16` (`~11.28 GiB` per full 1M snapshot; set `PROMPT_CACHE_GIB=0` to disable); on 96 GB Macs, pass `CONTEXT=131072 PROMPT_CACHE_GIB=4` for `65.10 GiB` base, or add `TF_M5_IK_Q8=1` to save `~1.36 GiB` at 1M.)*

### 5. Boot on Startup (macOS `LaunchDaemon`)

Copy [`launchd/com.tensorfold.nemochonk-mxfp4.daemon.example.plist`](launchd/com.tensorfold.nemochonk-mxfp4.daemon.example.plist) to `/Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist`, replace `YOUR_USER` and `YOUR_API_KEY`, and install it owned by `root:wheel` with mode `600`:

```bash
sudo cp launchd/com.tensorfold.nemochonk-mxfp4.daemon.example.plist /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
sudo chown root:wheel /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
sudo chmod 600 /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
sudo launchctl enable system/com.tensorfold.nemochonk-mxfp4
sudo launchctl bootstrap system /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
```

## Qualification (`recipe-harness` Runs `20261219-073001-logic` & `20261219-073346-prefill-1m` @ 1M Context)

Full scrubbed transcripts and summaries are archived in [`evidence/20261219-073001-logic/`](evidence/20261219-073001-logic/), [`evidence/20261219-073346-prefill-1m/`](evidence/20261219-073346-prefill-1m/), [`evidence/20261218-025800-logic/`](evidence/20261218-025800-logic/), [`evidence/20261218-012002-prefill-1m/`](evidence/20261218-012002-prefill-1m/), and [`evidence/niah-1m-20261218.json`](evidence/niah-1m-20261218.json).

### 1M context cold prefill sweep (`20261219-073346-prefill-1m`) & NIAH recall

[Run `20261219-073346-prefill-1m` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-073346-prefill-1m/) (`plans/prefill-1m.toml`, commit `425299932d`, thinking off, `max_tokens=8`, `temperature=0`, `61%` system-wide free memory both idle and busy; decode tok/s and MTP-3 acceptance from `launchd.log`):

| Prompt Tokens | Cold Prefill (tok/s) | TTFT (s) | Decode (tok/s) | MTP-3 Accept |
|---:|---:|---:|---:|---:|
| `4,394` | **`6,739.3`** | `0.652` | **`263.4`** | `4/4` |
| `35,026` | **`6,873.2`** | `5.096` | **`247.1`** | `4/4` |
| `131,068` | **`6,283.5`** | `20.859` | **`178.7`** | `3/5` |
| `262,175` | **`5,455.8`** | `48.054` | **`215.1`** | `4/5` |
| `524,369` | **`4,174.5`** | `125.611` | **`197.6`** | `4/4` |
| `1,023,681` | **`2,913.9`** | **`351.306`** | **`162.5`** | `4/4` |

*(Vs prior `20261218-012002-prefill-1m` at 1M: cold prefill jumped `+47.8%` from `1,971.0 tok/s` / `519.4s` to `2,913.9 tok/s` / `351.3s`, and 1M decode jumped **`5.26x`** from `30.9 tok/s` to **`162.5 tok/s`**.)*

**Needle-in-a-Haystack (50% depth, unique random passkey, `temperature=0`, `thinking=false`, `6`-token verbatim reply, `0` reasoning tokens):**

| Target Bucket | Prompt Tokens | Passkey | Result | TTFT (s) | Prefill (tok/s) | Decode (tok/s) | MTP-3 Accept |
|---|---:|---|---|---:|---:|---:|---:|
| `131K` | `131,184` | `SILVER-748118` | **PASS** (exact, `stop`) | `23.69` | `5,538.7` | `138.5` | `3/4` |
| `262K` | `262,207` | `CEDAR-783887` | **PASS** (exact, `stop`) | `59.35` | `4,418.1` | `100.8` | `4/4` |
| `524K` | `524,707` | `SILVER-990356` | **PASS** (exact, `stop`) | `170.08` | `3,085.1` | `63.9` | `3/4` |
| `1M` | `1,008,070` | `AMBER-790405` | **PASS** (exact, `stop`) | `505.44` | `1,994.4` | `29.8` | `3/4` |

### 10-question logic gate (Thinking Off vs Thinking On)

Live interactive results (side-by-side Before/After replies and full Chain of Thought): [10-Question Logic Gate](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/) | [Run `20261219-073001-logic` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-073001-logic/)

- **Thinking Off** (`max_tokens=16,384`): **10/10 (100.0%)** | **200.4 tok/s** | 7,484 completion tokens | 37.3s total | 0 truncated
- **Thinking On** (`max_tokens=50,176`): **10/10 (100.0%)** | **196.8 tok/s** | 5,207 completion tokens | 15,431 reasoning chars | 26.5s total | 0 truncated | 0 `<think>` leaks

| # | Question | Dimension | Ground Truth | Thinking Off | Thinking On | Delta | Trace |
|---:|---|---|---:|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 184.4 tok/s, 18.42s, 3,397 tok) | **PASS** (`3`, 190.1 tok/s, 8.47s, 1,610 tok, 6,341c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/river-capacity/) |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 19.0 tok/s, 0.11s, 2 tok) | **PASS** (`C`, 169.6 tok/s, 1.47s, 249 tok, 934c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/syllogism/) |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 218.7 tok/s, 3.23s, 707 tok) | **PASS** (`Bob`, 199.0 tok/s, 2.68s, 533 tok, 1,663c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/knights-knaves/) |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 235.1 tok/s, 2.91s, 683 tok) | **PASS** (`Delta`, 199.0 tok/s, 2.81s, 560 tok, 1,634c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/scheduling-csp/) |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 218.2 tok/s, 1.20s, 262 tok) | **PASS** (`25`, 207.8 tok/s, 0.82s, 170 tok, 320c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/bayes-base-rate/) |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 210.6 tok/s, 1.25s, 263 tok) | **PASS** (`23`, 218.9 tok/s, 1.83s, 400 tok, 828c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/state-tracking/) |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 278.3 tok/s, 1.79s, 497 tok) | **PASS** (`68`, 222.1 tok/s, 2.52s, 559 tok, 1,030c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/code-trace/) |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 190.1 tok/s, 4.81s, 915 tok) | **PASS** (`21`, 168.0 tok/s, 2.74s, 460 tok, 1,457c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/adversarial-pigeonhole/) |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 215.3 tok/s, 2.70s, 582 tok) | **PASS** (`58`, 227.3 tok/s, 1.96s, 445 tok, 662c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/modular-crt/) |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 189.2 tok/s, 0.93s, 176 tok) | **PASS** (`100`, 188.9 tok/s, 1.17s, 221 tok, 562c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/dedup-invariant/) |

### speculative decoding (drafted vs undrafted)

- **Speculative Decoding**: Wall-clock avg Drafted **205.3 tok/s** vs Undrafted **142.4 tok/s** (**1.44x** wall speedup) | Greedy parity **4/4** exact | Engine **2.01 tok/round**, 56.2% accepted

| Domain | Drafted Wall (tok/s) | Undrafted Wall (tok/s) | Wall Speedup | Parity (SHA) |
|---|---:|---:|---:|---|
| `prose` | 175.7 | 143.6 | **1.22x** | **EXACT** (`e3b0c44298fc`) |
| `code` | 211.9 | 143.1 | **1.48x** | **EXACT** (`3d6ee93ca28d`) |
| `structured` | 234.2 (`244.5` post-TTFT) | 140.7 (`149.6` post-TTFT) | **1.66x** | **EXACT** (`640a1e62d7bf`) |
| `list` | 199.2 | 142.2 | **1.40x** | **EXACT** (`e3b0c44298fc`) |

*Parity note:* On `prose` and `list`, NemoChonk spontaneously opens `[THINK]` even with `reasoning_effort: "none"` and stays inside `reasoning_content` at the 256-token cap, so the harness hashes an empty visible `content` string (`e3b0c44298fc`). Server-side raw 256-token stream digests in `launchd.log` confirm exact token-for-token equality (`structured`: `abe2e1e73c6b`, `list`: `3a8f01bedd82`).

### built-in vision check

- **Built-in Vision Check**: **6/6 (100.0%)** | **142.2 tok/s** | 236 completion tokens | 1.7s total

| # | Case | Dimension | Expected | Result |
|---:|---|---|---|---|
| 1 | `color-shape` | Color and shape recognition | `red circle` | **PASS** (`red circle`, 101.7 tok/s, 0.18s, 18 tok) |
| 2 | `ocr-code` | Verbatim alphanumeric OCR | `CODE-4829` | **PASS** (`CODE-4829`, 71.4 tok/s, 0.15s, 11 tok) |
| 3 | `object-count` | Visual object counting | `5` | **PASS** (`5`, 214.4 tok/s, 0.53s, 113 tok) |
| 4 | `spatial-layout` | Spatial localization (left vs right) | `triangle` | **PASS** (`triangle`, 94.2 tok/s, 0.19s, 18 tok) |
| 5 | `multi-image-compare` | Multi-image OCR + arithmetic | `164` | **PASS** (`164`, 153.1 tok/s, 0.41s, 62 tok) |
| 6 | `chart-bar-max` | Chart / bar height comparison | `B` | **PASS** (`B`, 68.0 tok/s, 0.21s, 14 tok) |

### checks

| Check | Result |
|---|---|
| agentic-hermes | right; 6 replies, 4/4 trail modules read, 0 repeat reads, longest identical run 1, peak prompt 21226 tokens; turn1 11641 tok @ 5855.6 tok/s (1.988s), warm cache 88.6% (avg ttft 0.43s), 6.5 s |
| gsm8k | gsm8k (thinking off): 40/50 (80.0%); 0 errors, 1 cut, 230.1 tok/s (40s) |
| mmlu | mmlu (thinking off): 37/57 (64.9%, 57 subj x 1); 0 errors, 1 cut, 146.1 tok/s (22s) |
| prefill | 4406 tokens 6303.3 tok/s (0.699 s), 17490 tokens 7024.1 tok/s (2.49 s), 34961 tokens 6856.4 tok/s (5.099 s) |
| structured | 18/18 obey, drafted == plain 12/12; a bad regex -> 400 (176.9 tok/s) |
| tools | 3/5 tool cases right; failed named (calls ['book_flight', 'book_flight']); named/stream (calls ['book_flight', 'book_flight']) (197.9 tok/s) |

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
