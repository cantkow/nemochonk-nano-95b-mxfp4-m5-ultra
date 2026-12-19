# Mistral 5 Nano Preview (NemoChonk-95B-A7B MXFP4 + MTP-3 + Pixtral Vision, 1M Context) on Apple M5 Ultra

![Mistral 5 Nano Preview (NemoChonk) on Apple M5 Ultra](social-card.png)

**[Live Telemetry Dossier (`20261219-181228-logic`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-181228-logic/)** | **[1M Prefill Sweep (`20261219-181510-prefill-1m`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-181510-prefill-1m/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/)** | **[PR Code & Diff (`feat/nemochonk-metal`)](docs/PR.md)** | **[Browse Source (`57` files)](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&dir=source)** | **[Download `.tar.gz`](https://recipes.c21r.com/archives/nemochonk-nano-95b-mxfp4-m5-ultra.tar.gz)**

Official [`mistralai/NemoChonk-Nano-95B-A7B-Preview`](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) checkpoint (**95B total / 7B active**, MXFP4 routed experts + BF16 dense/attention/shared/embed/head, `58.98 GiB` on disk, no re-quantization required) running natively on **Apple M5 Ultra** via TensorFold Metal 4.1 NAX (`mistral5` family, `778434d913` on `feat/nemochonk-metal`) with **1M (`1,048,576`) native context**, **Metal 4.1 native NAX Q4a/Q8 decode (`TF_M5_Q4=1`) + `65K` Q4a draft shortlist**, **GPU sampling + FP32 grammar masking + coupled MTP-3 + `copy_drafts` speculative decoding (`M=1..16` bit-exact, `308.3 tok/s` / `2.09x` on structured, `229-234 tok/s` live sampled `T=1.0`)**, **1M NAX DSA indexer scores + 80-partition parallel radix top-k (`176.5 tok/s` decode at 1M)**, **double-buffered MoE NAX64 prefill (`7,261 tok/s` at 17.5K)**, **shared-KV 30-layer Pixtral vision (`1.43x` faster at 1540px)**, **xgrammar structured output**, **prompt caching with warm turns (`--prompt-cache-gib 16`)**, **optional-reasoning `thinking_budget`**, **Tekken v15** tokenizer/renderer, and **`--no-thinking` default** (`75.41 GiB` base Metal residency at 1M + `16 GiB` prompt cache; `65.10 GiB` base at 131K for 96 GB Macs).

## Headline Results (`20261219-181228-logic` & `20261219-181510-prefill-1m` @ 1M vs Prior `425299932d`)

Comparing the prior 1M qualification (`20261219-073001-logic` and `20261219-073346-prefill-1m` on `425299932d`, SIMT Q4a/Q8 decode, CPU sampling) against the current 1M qualification (`20261219-181228-logic` and `20261219-181510-prefill-1m` on `778434d913`, Metal 4.1 NAX Q4a/Q8 decode, producer-fused `SUMS32`, GPU sampling + coupled MTP-3, 1M NAX DSA scores + 80-partition top-k, double-buffered MoE NAX64 prefill, shared-KV Pixtral vision NAX; `TF_M5_Q4=1`, `TF_M5_DRAFT_VOCAB=65536`, `TF_METAL4_SPIN_US=2000`, `TF_ADAPTIVE_DEPTH=1`, `TF_INDEXED_SUFFIX=1`, `TF_SUFFIX_VOTE=1`):

| Metric | Prior 1M (`425299932d`, SIMT Q4a) | Current 1M (`778434d913`, Metal 4.1 NAX) | Delta |
|---|---:|---:|---:|
| **Speculative wall-clock (avg 4 cases)** | `205.2 tok/s` vs `142.4` plain (`1.44x`) | **`230.3 tok/s` vs `140.9` plain (`1.63x`)** | **`+12.2%`** drafted (`2.28` vs `2.01 tok/rnd`, `4/4` exact) |
| **Peak structured decode (256 tok)** | `244.5 tok/s` (`234.2` wall, `1.66x`) | **`308.3 tok/s` (`293.2` wall, `2.11x`)** | **`+26.1%`** post-TTFT / **`+25.2%`** wall |
| **Code speculative decode (256 tok)** | `211.9 tok/s` wall (`1.48x`) | **`235.3 tok/s` wall (`243.2` decode, `1.66x`)** | **`+11.0%`** wall |
| **Live sampled `T=1.0` coupled MTP** | CPU sampling (uncoupled) | **`234.0` (code) / `229.2 tok/s` (reason)** | GPU sampler + coupled MTP (`2.28 tok/rnd`) |
| **1M Decode (`1,024,336` tok)** | `162.5 tok/s` (`4/4` MTP accept) | **`176.5 tok/s`** (`4/5` MTP accept) | **`+8.6%`** (`5.71x` vs `c6937527ce`) |
| **131K / 524K Decode** | `178.7 / 197.6 tok/s` | **`230.2 / 208.9 tok/s`** | **`+28.8%`** / **`+5.7%`** |
| **Prefill (4.4K / 17.5K / 35.0K)** | `6,303 / 7,024 / 6,856 tok/s` | **`6,500 / 7,261 / 7,096 tok/s`** | **`+3.1%` to `+3.5%`** |
| **Long Prefill (35K / 131K / 262K / 524K)** | `6,873 / 6,284 / 5,456 / 4,175 tok/s` | **`7,140 / 6,524 / 5,623 / 4,229 tok/s`** | **`+1.3%` to `+3.9%`** |
| **Logic (thinking off, 16K)** | `10/10` (`200.4 tok/s`, `37.3s`, peak `278.3`) | **`10/10` (`215.0 tok/s`, `26.9s`, peak `295.6`)** | **`10/10`** (`+7.3%` tok/s, `-27.9%` wall) |
| **Logic (thinking on, 50K)** | `10/10` (`196.8 tok/s`, `26.5s`, peak `227.3`) | **`10/10` (`217.4 tok/s`, `24.0s`, peak `255.7`)** | **`10/10`** (`+10.5%` tok/s, `0` cut, `0` leaks) |
| **GSM8K-50 (thinking off)** | `40/50` (`80.0%`, `230.1 tok/s`, `40s`, `1` cut) | **`40/50` (`80.0%`, `239.3 tok/s`, `32s`, `0` cut)** | **`+4.0%`** tok/s, **`-20.0%`** wall |
| **MMLU-57 (thinking off)** | `37/57` (`64.9%`, `146.1 tok/s`, `22s`) | **`37/57` (`64.9%`, `164.8 tok/s`, `19s`)** | **`+12.8%`** tok/s |
| **Hermes Agentic** | PASS (`6.5s`, `5,856 tok/s`, `0.43s` TTFT) | **PASS (`6.4s`, `6,092 tok/s`, `0.42s` TTFT)** | **`+4.0%`** turn1 prefill (`88.5%` cache) |
| **Structured (`xgrammar`)** | `18/18` (`176.9 tok/s`, `12/12` parity) | **`18/18` (`172.1 tok/s`, `12/12` parity)** | **`18/18`** (`bad regex -> 400`) |
| **Tools** | `3/5` (`197.9 tok/s`) | **`3/5` (`232.4 tok/s`)** | **`+17.4%`** (same duplicate-call note below) |
| **Built-in Vision** | `6/6` (`142.2 tok/s`, `1.7s`) | **`6/6` (`142.9 tok/s`, `1.7s`)** | **`100.0%`** (`1.43x` faster `1540px` ViT encode) |
| **Base Metal Residency (1M)** | `75.41 GiB` (loaded in `9.1s`) | **`75.41 GiB`** (loaded in `9.0s`) | Parity (`nax=true, nax_q=true`) |

*(Binary SHA-256 `248bef7c086ba0a4c4739e2eab205ef0c7bdf2a3860ff9492052ee878b752ccb`, commit `778434d913`. Prior 1M runs [`20261219-073001-logic`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-073001-logic/) and [`20261219-073346-prefill-1m`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-073346-prefill-1m/) ran `425299932d`, [`20261218-025800-logic`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-025800-logic/) ran `6c49255154`, [`20261218-011629-logic`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-011629-logic/) and [`20261218-012002-prefill-1m`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-012002-prefill-1m/) ran `c6937527ce`, and 131K run [`20261218-000030-logic`](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-000030-logic/) ran `92543f85dc`.)*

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
- **Metal memory (`1` stream, `TF_M5_Q4=1`, `TF_M5_DRAFT_VOCAB=65536`, `mtp=3`, `vision=on`):** **`75.41 GiB`** at `1,048,576` context (loaded in `9.0s`; or **`65.10 GiB`** at `131,072` context via `CONTEXT=131072`; opt-in `TF_M5_IK_Q8=1` saves another `~1.36 GiB` at 1M):
  - `53.94 GiB` base aligned Metal weights (MXFP4 routed experts + BF16 backbone/embed/head)
  - `1.74 GiB` MTP-3 drafter (`mtp_layers.0`, `depth=3`, DSA `topk=2048`)
  - `3.11 GiB` Pixtral 30-layer ViT + `2x2` `patch_merger` (`58.79 GiB` total weights)
  - `2.93 GiB` on-the-fly Metal 4.1 NAX affine Q4a/Q8 decode weights (`group-32` affine Q4a dense projections + `group-64` Q8 target `lm_head`/router `gate`/`w_db`/`wk`/`wq_b` + `65K` affine Q4a draft-only `lm_head`; BF16 retained for NAX prefill)
  - `11.71 GiB` recurrent/KV state at 1M (`4.00 GiB` K + `4.00 GiB` V + `2.00 GiB` indexer K + `1.25 GiB` MTP KV/IK + 16-row verify GDP/conv history)
  - `1.98 GiB` scratch buffers at 1M (including `0.50 GiB` `dsa_scores`, parallel top-k scratch, and `0.71 GiB` vision scratch for up to `12,100` patches / `1540x1540`)

## Engine & PR Patch Highlights (`778434d913`)

See the dedicated **[PR Patch & Diff page](docs/PR.md)** for the 9 individual `git format-patch` files, the combined `662 KB` unified diff (`patches/feat-nemochonk-metal.diff`), `SHA256SUMS.txt`, all 57 added/modified TensorFold source files (`source/`), and `git am` / `git apply` instructions against upstream `ashhart/TensorFold@c44436b7a5`.

- **Metal 4.1 Native NAX Q4a & Q8 Decode (`metal_linear_nax_quant.metal`):** Hardware-accelerated `bfloat x uint4b_format` (`BM=8/16`, `NT=16/32`, `SK=4/8`) and `bfloat x int8_t` (`0`-barrier 4-tile/TG `lm_head`) with zero-barrier producer-fused `SUMS32` buffers across wide norms, GDP, MQA, MoE combine, and Q4a activations. Cuts `M=16` verify latency by **`1.73x`** (`26.8 ms -> 15.49 ms`) and `M=16` `lm_head` by **`2.66x`** (`1.81 ms -> 0.68 ms`) with bit-exact `max_abs=0.000e0` across `M=1..16`. Opt-in `TF_M5_Q4=2` (`g64`) and `TF_M5_Q4=3` (`q4a_lm`) remain available for experimentation; `TF_M5_Q4=1` (Q4a `g32` dense + Q8 NAX `lm_head`) stays default to preserve full GSM8K/MMLU/logic quality.
- **GPU Sampling + FP32 Grammar Mask + Coupled MTP (`metal_verify_opt.metal`, `forward.zig`, `mtp.zig`, `lanes_adapter.zig`):** Wires `tf_sample_full_f32` and `m5_grammar_mask_f32` directly in `forwardSlotEx`, adds coupled GPU-sampled MTP drafting with `m5_picked_prob_f32`, fused greedy MTP `m5_q4a_lm_top1_part` + `m5_top1_prob_reduce`, `VTable.probabilities`, and calibrated NAX `lanes.Facts` (`draft_probabilities`, `root_copies`, `lone_cost_tile=4`, exact NAX `win_costs`). Drives speculative decode to **`230.3 tok/s` wall (`1.63x`, `2.28 tok/round`, peak `structured` `308.3 tok/s` / `2.09x`)** and live sampled `T=1.0, min_p=0.005` decode to **`234.0` (code) / `229.2 tok/s` (reasoning)**.
- **1M-Context NAX DSA Indexer Scores & 80-Partition Parallel Radix Top-K (`metal_dsa.metal`, `metal_dsa_long.metal`, 100% lossless):** Routes `M=1..16` at `max_kv >= 16384` through Metal 4 NAX (`relaxed_precision=false`, `exact=true mm=0` at 1M: `0.459 / 0.466 / 0.494 ms` for `M=1/4/8`, **`1.96x-3.33x`** faster multi-row) and adds native `bfloat x int8_t` NAX `m5_dsa_scores_nax_ik8_i8` (`0.340 / 0.347 / 0.345 ms`, **`2.65x-4.83x`** faster, `exact=true mm=0` at 1M) plus 80-partition parallel top-k (1 TG/core on M5 Ultra). Drives 1M decode to **`176.5 tok/s` (`5.71x` vs baseline)**.
- **Double-Buffered MoE NAX64 Prefill & Shared-KV Pixtral Vision (`metal_moe_nax.metal`, `metal_mtp_vis.metal`):** Option A double-buffered cooperative FP4 dequant (`Xs[2]+Ws_tg[2]`) reaches `78.59 TFLOPS` on `moe_w1_tg64`, `59.00 TFLOPS` on `moe_w2_tg64`, and **`7,261 tok/s`** at 17.5K / **`7,140 tok/s`** at 35K live prefill. TG-shared K/V across 4 SGs in `m5_vis_attn_nax` speeds `1540x1540` Pixtral vision encoding by **`1.43x`** (`1,696 ms -> 1,180 ms`) and `896x896` by `1.17x` (`262 ms -> 226 ms`).
- **Bit-exact parity (`tf-m5-bench --verify` & `--long`):** `max_abs=0.000e0` across `M=1..16`, deferred rollback (`keep=1, 3, 7, 15`), GPU sampler parity (`0/0` mismatches), greedy and coupled sampled MTP, plus `exact=true mm=0` across `16K/262K/1M` on both BF16 and INT8 `ik_cache`.
- **Default `--no-thinking`, `thinking_budget`, & Prompt Caching (`--prompt-cache-gib 16`):** Thinking is off unless explicitly requested; `think_start`-gated `thinking_budget` arms only when `[THINK]` is emitted at token 0. GPU blit snapshots achieve **`88.5%` warm cache** and **`6.4s`** wall time on multi-turn `agentic-hermes`.

## Quick Start

### 1. Clone Recipe & Build TensorFold Native (Zig 0.17.0, macOS Metal 4)

```bash
git clone https://recipes.c21r.com/git/nemochonk-nano-95b-mxfp4-m5-ultra.git
git clone --branch feat/nemochonk-metal --single-branch https://recipes.c21r.com/git/TensorFold.git ~/github/TensorFold-nemochonk
cd ~/github/TensorFold-nemochonk
git checkout 778434d9132106232d0d731b63974f8298b34be9
zig build native -Doptimize=ReleaseFast
```

*(Hosted directly on `recipes.c21r.com` over public Git Smart HTTP; no GitHub account or token is required. You can also clone upstream `https://github.com/ashhart/TensorFold.git` at `c44436b7a5` and apply the bundled patches from `patches/`, or browse all 57 modified/added source files directly under `source/`.)*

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

## Qualification (`recipe-harness` Runs `20261219-181228-logic` & `20261219-181510-prefill-1m` @ 1M Context)

Full scrubbed transcripts and summaries are archived in [`evidence/20261219-181228-logic/`](evidence/20261219-181228-logic/), [`evidence/20261219-181510-prefill-1m/`](evidence/20261219-181510-prefill-1m/), [`evidence/20261219-073001-logic/`](evidence/20261219-073001-logic/), [`evidence/20261219-073346-prefill-1m/`](evidence/20261219-073346-prefill-1m/), [`evidence/20261218-025800-logic/`](evidence/20261218-025800-logic/), [`evidence/20261218-012002-prefill-1m/`](evidence/20261218-012002-prefill-1m/), and [`evidence/niah-1m-20261218.json`](evidence/niah-1m-20261218.json).

### 1M context cold prefill sweep (`20261219-181510-prefill-1m`) & NIAH recall

[Run `20261219-181510-prefill-1m` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-181510-prefill-1m/) (`plans/prefill-1m.toml`, commit `778434d913`, thinking off, `max_tokens=8`, `temperature=0`, `66%` free idle / `33%` free busy; decode tok/s and MTP-3 acceptance from the server log):

| Prompt Tokens | Cold Prefill (tok/s) | TTFT (s) | Decode (tok/s) | MTP-3 Accept |
|---:|---:|---:|---:|---:|
| `4,414` | `4,207.8` (`6,500.0` in `logic`) | `1.049` (`0.680` in `logic`) | `175.5` | `3/10` |
| `34,987` | **`7,140.2`** | **`4.900`** | `188.4` | `3/6` |
| `130,976` | **`6,524.3`** | **`20.075`** | **`230.2`** | `4/6` |
| `262,260` | **`5,623.4`** | **`46.637`** | **`202.8`** | `4/6` |
| `524,398` | **`4,229.3`** | **`123.991`** | **`208.9`** | `4/4` |
| `1,024,336` | **`2,878.8`** | **`355.816`** | **`176.5`** | `4/5` |

*(Vs prior `20261219-073346-prefill-1m` on `425299932d`: `35K` through `524K` prefill improved `+1.3%` to `+3.9%` via double-buffered MoE NAX64, `131K` decode jumped `+28.8%` to `230.2 tok/s`, and `1M` decode jumped **`+8.6%`** from `162.5 tok/s` to **`176.5 tok/s`** (`5.71x` faster than `c6937527ce`'s `30.9 tok/s`). Note that `20261219-181510-prefill-1m` ran on a dedicated qualification instance while the primary `0.0.0.0:8888` instance remained resident; the first `4,414`-token probe paid `~0.35s` initial prompt-cache wake overhead, while steady-state `4,420`-token cold prefill in `20261219-181228-logic` hit `6,500.0 tok/s`.)*

**Needle-in-a-Haystack (50% depth, unique random passkey, `temperature=0`, `thinking=false`, `6`-token verbatim reply, `0` reasoning tokens):**

| Target Bucket | Prompt Tokens | Passkey | Result | TTFT (s) | Prefill (tok/s) | Decode (tok/s) | MTP-3 Accept |
|---|---:|---|---|---:|---:|---:|---:|
| `131K` | `131,184` | `SILVER-748118` | **PASS** (exact, `stop`) | `23.69` | `5,538.7` | `138.5` | `3/4` |
| `262K` | `262,207` | `CEDAR-783887` | **PASS** (exact, `stop`) | `59.35` | `4,418.1` | `100.8` | `4/4` |
| `524K` | `524,707` | `SILVER-990356` | **PASS** (exact, `stop`) | `170.08` | `3,085.1` | `63.9` | `3/4` |
| `1M` | `1,008,070` | `AMBER-790405` | **PASS** (exact, `stop`) | `505.44` | `1,994.4` | `29.8` | `3/4` |

### 10-question logic gate (Thinking Off vs Thinking On)

Live interactive results (side-by-side Before/After replies and full Chain of Thought): [10-Question Logic Gate](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/) | [Run `20261219-181228-logic` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-181228-logic/)

- **Thinking Off** (`max_tokens=16,384`): **10/10 (100.0%)** | **215.0 tok/s** | 5,781 completion tokens | 26.9s total | 0 truncated
- **Thinking On** (`max_tokens=50,176`): **10/10 (100.0%)** | **217.4 tok/s** | 5,206 completion tokens | 15,640 reasoning chars | 24.0s total | 0 truncated | 0 `<think>` leaks

| # | Question | Dimension | Ground Truth | Thinking Off | Thinking On | Delta | Trace |
|---:|---|---|---:|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 179.6 tok/s, 10.30s, 1,850 tok) | **PASS** (`3`, 205.2 tok/s, 8.82s, 1,810 tok, 7,186c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/river-capacity/) |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 29.0 tok/s, 0.07s, 2 tok) | **PASS** (`C`, 193.7 tok/s, 1.27s, 246 tok, 919c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/syllogism/) |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 239.5 tok/s, 3.11s, 744 tok) | **PASS** (`Bob`, 221.5 tok/s, 1.81s, 402 tok, 1,077c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/knights-knaves/) |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 263.7 tok/s, 2.83s, 745 tok) | **PASS** (`Delta`, 221.4 tok/s, 2.00s, 443 tok, 1,326c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/scheduling-csp/) |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 235.8 tok/s, 1.11s, 262 tok) | **PASS** (`25`, 233.5 tok/s, 0.73s, 170 tok, 320c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/bayes-base-rate/) |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 226.6 tok/s, 1.22s, 276 tok) | **PASS** (`23`, 237.2 tok/s, 1.54s, 366 tok, 767c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/state-tracking/) |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 295.6 tok/s, 1.55s, 459 tok) | **PASS** (`68`, 248.6 tok/s, 2.25s, 559 tok, 1,030c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/code-trace/) |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 202.7 tok/s, 3.87s, 784 tok) | **PASS** (`21`, 201.2 tok/s, 2.74s, 552 tok, 1,811c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/adversarial-pigeonhole/) |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 238.2 tok/s, 2.06s, 491 tok) | **PASS** (`58`, 255.7 tok/s, 1.74s, 446 tok, 663c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/modular-crt/) |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 216.8 tok/s, 0.78s, 168 tok) | **PASS** (`100`, 204.6 tok/s, 1.04s, 212 tok, 541c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/dedup-invariant/) |

### speculative decoding (drafted vs undrafted)

- **Speculative Decoding**: Wall-clock avg Drafted **230.3 tok/s** vs Undrafted **140.9 tok/s** (**1.63x** wall speedup; harness post-TTFT avg **443.1** vs **271.9 tok/s**, **1.63x**) | Greedy parity **4/4** exact | Engine **2.28 tok/round**, 50.2% accepted, 5.15 ms/round

| Domain | Drafted Wall (tok/s) | Undrafted Wall (tok/s) | Wall Speedup | Parity (SHA) |
|---|---:|---:|---:|---|
| `prose` | 183.1 (`187.2` decode) | 142.4 | **1.29x** | **EXACT** (`e3b0c44298fc`) |
| `code` | 235.3 (`243.2` decode) | 141.7 | **1.66x** | **EXACT** (`3d6ee93ca28d`) |
| `structured` | **293.2** (`308.3` post-TTFT) | 138.9 (`147.2` post-TTFT) | **2.11x** | **EXACT** (`053ab9c7a6e8`) |
| `list` | 209.5 (`216.6` decode) | 140.8 | **1.49x** | **EXACT** (`e3b0c44298fc`) |

*Parity & sampling note:* On `prose` and `list`, NemoChonk spontaneously opens `[THINK]` even with `reasoning_effort: "none"` and stays inside `reasoning_content` at the 256-token cap, so the harness hashes an empty visible `content` string (`e3b0c44298fc`). Server-side raw 256-token stream digests confirm exact token-for-token equality across all 4 cases (`prose`: `40eb84b84c1a`, `code`: `bc32090635a5`, `structured`: `8e0298e0b292`, `list`: `3a8f01bedd82`). With live default sampling (`temperature=1.0, top_p=1.0, min_p=0.005, seed=42`, GPU sampler + coupled MTP-3 + copies), 256-token decode reaches **`234.0 tok/s`** on code (`143/251` accepted, `2.29 tok/round`) and **`229.2 tok/s`** on reasoning (`142/269` accepted, `2.27 tok/round`).

### built-in vision check

- **Built-in Vision Check**: **6/6 (100.0%)** | **142.9 tok/s** | 236 completion tokens | 1.7s total

| # | Case | Dimension | Expected | Result |
|---:|---|---|---|---|
| 1 | `color-shape` | Color and shape recognition | `red circle` | **PASS** (`red circle`, 82.9 tok/s, 0.22s, 18 tok) |
| 2 | `ocr-code` | Verbatim alphanumeric OCR | `CODE-4829` | **PASS** (`CODE-4829`, 75.9 tok/s, 0.14s, 11 tok) |
| 3 | `object-count` | Visual object counting | `5` | **PASS** (`5`, 224.2 tok/s, 0.50s, 113 tok) |
| 4 | `spatial-layout` | Spatial localization (left vs right) | `triangle` | **PASS** (`triangle`, 94.2 tok/s, 0.19s, 18 tok) |
| 5 | `multi-image-compare` | Multi-image OCR + arithmetic | `164` | **PASS** (`164`, 156.6 tok/s, 0.40s, 62 tok) |
| 6 | `chart-bar-max` | Chart / bar height comparison | `B` | **PASS** (`B`, 70.7 tok/s, 0.20s, 14 tok) |

### checks

| Check | Result |
|---|---|
| agentic-hermes | right; 6 replies, 4/4 trail modules read, 0 repeat reads, longest identical run 1, peak prompt 21226 tokens; turn1 11593 tok @ 6092.0 tok/s (1.903s), warm cache 88.5% (avg ttft 0.42s), 6.4 s |
| gsm8k | gsm8k (thinking off): 40/50 (80.0%); 0 errors, 0 cut, 239.3 tok/s (32s) |
| mmlu | mmlu (thinking off): 37/57 (64.9%, 57 subj x 1); 0 errors, 1 cut, 164.8 tok/s (19s) |
| prefill | 4420 tokens 6500.0 tok/s (0.68 s), 17528 tokens 7261.0 tok/s (2.414 s), 34984 tokens 7096.1 tok/s (4.93 s) |
| structured | 18/18 obey, drafted == plain 12/12; a bad regex -> 400 (172.1 tok/s) |
| tools | 3/5 tool cases right; failed named (calls ['book_flight', 'book_flight']); named/stream (calls ['book_flight', 'book_flight']) (232.4 tok/s) |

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
