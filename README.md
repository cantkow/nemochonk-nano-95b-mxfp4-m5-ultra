# Mistral 5 Nano Preview (NemoChonk-95B-A7B MXFP4 + MTP-3 + Pixtral Vision) on Apple M5 Ultra

![Mistral 5 Nano Preview (NemoChonk) on Apple M5 Ultra](social-card.png)

**[Live Telemetry Dossier (`20261218-000030-logic`)](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-000030-logic/)** | **[10-Question Logic Gate (Before/After + CoT)](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/)** | **[PR Patch & Diff (`feat/nemochonk-metal`)](docs/PR.md)** | **[Browse Source (`25` files)](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&dir=source)** | **[Download `.tar.gz`](https://recipes.c21r.com/archives/nemochonk-nano-95b-mxfp4-m5-ultra.tar.gz)**

Official [`mistralai/NemoChonk-Nano-95B-A7B-Preview`](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) checkpoint (**95B total / 7B active**, MXFP4 routed experts + BF16 dense/attention/shared/embed/head, `58.98 GiB` on disk, no re-quantization required) running natively on **Apple M5 Ultra** via TensorFold Metal 4 NAX (`mistral5` family, `c6937527ce` on `feat/nemochonk-metal`) with **MTP-3 speculative decoding**, **30-layer Pixtral vision**, **xgrammar structured output**, **Tekken v15** tokenizer/renderer, and **`--no-thinking` default** at **131,072 context** (`66.30 GiB` total Metal residency; fits comfortably on 96 GB+ Apple Silicon Macs).

## Headline Results (`20261218-000030-logic` vs `96e447ac05` Baseline)

Comparing the prior text-only `xgrammar` run (`20261217-225815-logic`, commit `96e447ac05`, no MTP-3, no vision) against the full release (`20261218-000030-logic`, commit `92543f85dc` / `c6937527ce`, MTP-3 + Pixtral vision, `TF_M5_Q8=1`):

| Metric | Text-Only Baseline (`96e447ac05`) | Full MTP-3 + Vision (`c6937527ce`) | Delta |
|---|---:|---:|---:|
| **Speculative drafted (avg)** | - | **`177.5 tok/s`** | **`1.54x`** vs `115.6` plain (`4/4` exact) |
| **Peak structured decode (256 tok)** | - | **`220.2 tok/s`** | **`1.88x`** vs `117.3` plain |
| **Verify round latency** | - | **`12.2 ms/rnd`** | `2.17 tok/rnd`, `54%` acc (`547/1,009`) |
| **Logic (thinking off, 16K)** | `10/10` (`115.3 tok/s`) | **`10/10` (`178.1 tok/s`)** | **`+54.5%`** (peak `210.4` on `scheduling-csp`) |
| **Logic (thinking on, 50K)** | `10/10` (`115.5 tok/s`) | **`10/10` (`170.9 tok/s`)** | **`+48.0%`** (`0` cut, `0` leaks) |
| **GSM8K-50 (thinking off)** | `38/50` (`113.0 tok/s`, `72s`) | **`39/50` (`188.0 tok/s`, `43s`)** | **`+66.4%`** tok/s |
| **MMLU-57 (thinking off)** | `34/57` (`102.5 tok/s`, `27s`) | **`34/57` (`138.6 tok/s`, `20s`)** | **`+35.2%`** tok/s |
| **Prefill (4.4K / 17.5K / 35.0K)** | `6,900 / 7,041 / 6,888 tok/s` | **`6,570 / 6,807 / 6,592 tok/s`** | `-4.8% / -3.3% / -4.3%` (MTP absorb) |
| **Structured (`xgrammar`)** | `18/18` (`107.7 tok/s`) | **`18/18` (`148.7 tok/s`)** | **`+38.1%`**, `drafted == plain 12/12` |
| **Tools** | `3/5` (`107.6 tok/s`) | **`3/5` (`194.6 tok/s`)** | **`+80.9%`** (see note below) |
| **Built-in Vision** | not enabled | **`6/6 (100.0%)`** | `124.9 tok/s` (`1.7s` total) |
| **Hermes Agentic** | PASS (`20.9s`) | **PASS (`17.9s`)** | **`-14.4%`** wall time (`4/4` files) |

*(Note on commits: `20261218-000030-logic` ran on `92543f85dc`. Published commit `c6937527ce` is identical except for removing a hardcoded local path fallback in `zig/tests/mistral5_smoke.zig`, leaving the `tensorfold-native` binary byte-identical with SHA-256 `ae9711a9b3b24958bb9aac724152580facd68a661b6cce1ba5a64ededfc5a361`.)*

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

- **Model architecture:** 72 layers (`40` blocks in TensorFold `mistral5`, hybrid pattern `M-M-M*EM...`), `dim=3072`, `n_heads=16`, `n_kv_heads=1`, `head_dim=256`, `hidden_dim=12288`, `512` routed MXFP4 experts (`top-10`, `expert_hidden_dim=4096`, `expert_latent_dim=768`, `routed_scale=3.16`, `shortcut_moe_pos1=true`), `1` shared expert, DSA sparse attention (`topk=2048`), GDP linear layers (`24` QK/V heads, `3` Householder transforms), 3-stream wide residuals, `squared_relu` FFN, Tekken v15 tokenizer (`vocab_size=262,144`, `1,000` special tokens), `max_position_embeddings=1,048,576` (served at `131,072`).
- **Metal memory at 131,072 context (`1` stream, `TF_M5_Q8=1`, `mtp=3`, `vision=on`):** **`66.30 GiB`** total, loaded in `9.4s` (`7.8s` for 40 blocks):
  - `53.94 GiB` base aligned Metal weights (MXFP4 routed experts + BF16 backbone/embed/head)
  - `1.74 GiB` MTP-3 drafter (`mtp_layers.0`, `depth=3`, DSA `topk=2048`)
  - `3.11 GiB` Pixtral 30-layer ViT + `2x2` `patch_merger` (`58.79 GiB` total weights)
  - `4.44 GiB` on-the-fly Q8/Q4 decode weights (`group-64` Q8 dense + `group-32` Q4 draft-only `lm_head`; BF16 retained for NAX prefill)
  - `1.54 GiB` recurrent/KV state
  - `1.53 GiB` scratch buffers (including `0.71 GiB` vision scratch for up to `12,100` patches / `1540x1540`)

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

*(Non-loopback binds on `0.0.0.0` require `TENSORFOLD_API_KEY` via `Authorization: Bearer` or `x-api-key`. Total Metal residency is `66.30 GiB`, so no `iogpu.wired_limit_mb` override is required on 128 GB / 256 GB Macs; on 96 GB Macs, ensure `iogpu.wired_limit_mb` is at least `73728`.)*

### 5. Boot on Startup (macOS `LaunchDaemon`)

Copy [`launchd/com.tensorfold.nemochonk-mxfp4.daemon.example.plist`](launchd/com.tensorfold.nemochonk-mxfp4.daemon.example.plist) to `/Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist`, replace `YOUR_USER` and `YOUR_API_KEY`, and install it owned by `root:wheel` with mode `600`:

```bash
sudo cp launchd/com.tensorfold.nemochonk-mxfp4.daemon.example.plist /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
sudo chown root:wheel /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
sudo chmod 600 /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
sudo launchctl enable system/com.tensorfold.nemochonk-mxfp4
sudo launchctl bootstrap system /Library/LaunchDaemons/com.tensorfold.nemochonk-mxfp4.plist
```

## Qualification (`recipe-harness` Run `20261218-000030-logic`)

Full scrubbed transcripts and summaries are archived in [`evidence/20261218-000030-logic/`](evidence/20261218-000030-logic/).

### 10-question logic gate (Thinking Off vs Thinking On)

Live interactive results (side-by-side Before/After replies and full Chain of Thought): [10-Question Logic Gate](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/) | [Run `20261218-000030-logic` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-000030-logic/)

- **Thinking Off** (`max_tokens=16,384`): **10/10 (100.0%)** | **178.1 tok/s** | 8,702 completion tokens | 48.9s total | 0 truncated
- **Thinking On** (`max_tokens=50,176`): **10/10 (100.0%)** | **170.9 tok/s** | 7,139 completion tokens | 23,034 reasoning chars | 41.8s total | 0 truncated | 0 `<think>` leaks

| # | Question | Dimension | Ground Truth | Thinking Off | Thinking On | Delta | Trace |
|---:|---|---|---:|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 168.9 tok/s, 28.37s, 4,791 tok) | **PASS** (`3`, 163.5 tok/s, 22.49s, 3,677 tok, 14,128c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/river-capacity/) |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 25.6 tok/s, 0.08s, 2 tok) | **PASS** (`C`, 160.9 tok/s, 1.48s, 238 tok, 888c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/syllogism/) |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 195.7 tok/s, 3.92s, 768 tok) | **PASS** (`Bob`, 182.2 tok/s, 2.39s, 435 tok, 1,208c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/knights-knaves/) |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 210.4 tok/s, 3.44s, 724 tok) | **PASS** (`Delta`, 186.8 tok/s, 2.49s, 465 tok, 1,248c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/scheduling-csp/) |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 179.2 tok/s, 1.43s, 257 tok) | **PASS** (`25`, 186.2 tok/s, 1.18s, 219 tok, 529c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/bayes-base-rate/) |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 179.9 tok/s, 1.40s, 252 tok) | **PASS** (`23`, 188.4 tok/s, 1.65s, 310 tok, 667c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/state-tracking/) |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 204.0 tok/s, 1.70s, 347 tok) | **PASS** (`68`, 204.5 tok/s, 2.84s, 580 tok, 1,087c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/code-trace/) |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 174.4 tok/s, 4.59s, 800 tok) | **PASS** (`21`, 145.5 tok/s, 3.88s, 565 tok, 1,897c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/adversarial-pigeonhole/) |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 207.9 tok/s, 1.85s, 384 tok) | **PASS** (`58`, 195.4 tok/s, 2.10s, 410 tok, 665c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/modular-crt/) |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 181.6 tok/s, 2.08s, 377 tok) | **PASS** (`100`, 186.0 tok/s, 1.29s, 240 tok, 717c think) | both pass | [Before/After](https://recipes.c21r.com/logic/nemochonk-nano-95b-mxfp4-m5/dedup-invariant/) |

### speculative decoding (drafted vs undrafted)

- **Speculative Decoding**: Drafted **177.5 tok/s** vs Undrafted **115.6 tok/s** (**1.54x** speedup) | Greedy parity **4/4** exact | Engine **2.17 tok/round**, 54% accepted

| Domain | Drafted (tok/s) | Undrafted (tok/s) | Speedup | TTFT | Parity (SHA) |
|---|---:|---:|---:|---:|---|
| `prose` | 150.7 | 115.4 | **1.31x** | - | **EXACT** (`e3b0c44298fc`) |
| `code` | 177.9 | 115.0 | **1.55x** | - | **EXACT** (`e3b0c44298fc`) |
| `structured` | 220.2 | 117.3 | **1.88x** | 0.06s | **EXACT** (`fa111d7ef0bc`) |
| `list` | 161.1 | 114.8 | **1.40x** | - | **EXACT** (`e3b0c44298fc`) |

*Parity note:* On `prose`, `code`, and `list`, NemoChonk spontaneously opens `[THINK]` even with `reasoning_effort: "none"` and stays inside `reasoning_content` at the 256-token cap, so the harness hashes an empty visible `content` string (`e3b0c44298fc`). Server-side 256-token stream SHA-256 digests in `server.log` confirmed identical raw token streams between drafted and undrafted runs across all 4 prompts (`prose`: `bc24925f98e0`, `code`: `5c4053f3eaf1`, `structured`: `c855a4f782a0`, `list`: `c6bb8d8973ce`).

### built-in vision check

- **Built-in Vision Check**: **6/6 (100.0%)** | **124.9 tok/s** | 214 completion tokens | 1.7s total

| # | Case | Dimension | Expected | Result |
|---:|---|---|---|---|
| 1 | `color-shape` | Color and shape recognition | `red circle` | **PASS** (`red circle`, 97.3 tok/s, 0.18s, 18 tok) |
| 2 | `ocr-code` | Verbatim alphanumeric OCR | `CODE-4829` | **PASS** (`CODE-4829`, 43.9 tok/s, 0.11s, 5 tok) |
| 3 | `object-count` | Visual object counting | `5` | **PASS** (`5`, 172.3 tok/s, 0.66s, 113 tok) |
| 4 | `spatial-layout` | Spatial localization (left vs right) | `triangle` | **PASS** (`triangle`, 74.5 tok/s, 0.19s, 14 tok) |
| 5 | `multi-image-compare` | Multi-image OCR + arithmetic | `164` | **PASS** (`164`, 128.9 tok/s, 0.39s, 50 tok) |
| 6 | `chart-bar-max` | Chart / bar height comparison | `B` | **PASS** (`B`, 76.9 tok/s, 0.18s, 14 tok) |

### checks

| Check | Result |
|---|---|
| agentic-hermes | right; 6 replies, 4/4 trail modules read, 0 repeat reads, longest identical run 1, peak prompt 21433 tokens; turn1 11774 tok @ 6187.1 tok/s (1.903s), warm cache 0.0% (avg ttft 2.7s), 17.9 s |
| gsm8k | gsm8k (thinking off): 39/50 (78.0%); 0 errors, 1 cut, 188.0 tok/s (43s) |
| mmlu | mmlu (thinking off): 34/57 (59.6%, 57 subj x 1); 0 errors, 1 cut, 138.6 tok/s (20s) |
| prefill | 4389 tokens 6570.4 tok/s (0.668 s), 17522 tokens 6807.3 tok/s (2.574 s), 34962 tokens 6591.6 tok/s (5.304 s) |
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
