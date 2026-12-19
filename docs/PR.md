# TensorFold PR Patch, Diff & Source (`feat/nemochonk-metal`)

Full native Metal 4 implementation of the **Mistral 5 (`mistral5`)** family for **Mistral 5 Nano Preview (`mistralai/NemoChonk-Nano-95B-A7B-Preview`, MXFP4/BF16)**, hosted directly on **`recipes.c21r.com`** (all source files, patches, and cloneable Git history are also mirrored publicly here).

| Field | Value |
|---|---|
| **Upstream base** | [`ashhart/TensorFold`](https://github.com/ashhart/TensorFold) @ `c44436b7a5c0c5775b97288384bca9780fcfc7b1` (`2026-12-17`) |
| **Branch / head** | `feat/nemochonk-metal` @ `778434d9132106232d0d731b63974f8298b34be9` |
| **Public Git clone URL** | `https://recipes.c21r.com/git/TensorFold.git` (Smart HTTP, unauthenticated) |
| **Commits** | `9` (`57 files changed, 13791 insertions(+), 41 deletions(-)`) |
| **Combined unified diff** | [View Diff Inline](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2Ffeat-nemochonk-metal.diff) (`662 KB`, `14,488` lines) / [Download Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/feat-nemochonk-metal.diff) |
| **Changed/added source files** | [Browse `source/` (`57` files)](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&dir=source) |
| **Recipe tarball (all files)** | [Download `.tar.gz`](https://recipes.c21r.com/archives/nemochonk-nano-95b-mxfp4-m5-ultra.tar.gz) |
| **Patch checksums** | [SHA256SUMS.txt](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/SHA256SUMS.txt) |
| **Built binary SHA-256** | `248bef7c086ba0a4c4739e2eab205ef0c7bdf2a3860ff9492052ee878b752ccb` |

*(Note: Latest qualification runs `20261219-181228-logic` and `20261219-181510-prefill-1m` executed against `778434d913`. Prior 1M runs `20261219-073001-logic` and `20261219-073346-prefill-1m` executed against `425299932d`, `20261218-025800-logic` against `6c49255154`, `20261218-011629-logic` and `20261218-012002-prefill-1m` against `c6937527ce`, and `20261218-000030-logic` against `92543f85dc`.)*

## How to Clone or Apply

### Option A: Clone the full TensorFold branch directly from `recipes.c21r.com` (no auth)

```bash
git clone --branch feat/nemochonk-metal --single-branch https://recipes.c21r.com/git/TensorFold.git TensorFold-nemochonk
cd TensorFold-nemochonk
git checkout 778434d9132106232d0d731b63974f8298b34be9
```

### Option B: Fetch into an existing upstream `ashhart/TensorFold` checkout

```bash
git fetch https://recipes.c21r.com/git/TensorFold.git feat/nemochonk-metal
git log --oneline --stat c44436b7a5..FETCH_HEAD
git diff c44436b7a5..FETCH_HEAD
```

### Option C: Apply the 9 `git format-patch` commits (preserves commit history)

From a public checkout of `https://github.com/ashhart/TensorFold.git` at `c44436b7a5c0c5775b97288384bca9780fcfc7b1`:

```bash
BASE="https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches"
mkdir -p /tmp/nemochonk-patches
curl -sfL \
  -o /tmp/nemochonk-patches/0001-Add-native-Metal-Mistral-5-NemoChonk-family-and-Tekk.patch "$BASE/0001-Add-native-Metal-Mistral-5-NemoChonk-family-and-Tekk.patch" \
  -o /tmp/nemochonk-patches/0002-mistral5-optimize-Metal-4-NAX-prefill-and-concurrent.patch "$BASE/0002-mistral5-optimize-Metal-4-NAX-prefill-and-concurrent.patch" \
  -o /tmp/nemochonk-patches/0003-Enable-xgrammar-structured-output-and-Mistral-v15-to.patch "$BASE/0003-Enable-xgrammar-structured-output-and-Mistral-v15-to.patch" \
  -o /tmp/nemochonk-patches/0004-mistral5-add-MTP-3-speculative-decoding-and-Pixtral-.patch "$BASE/0004-mistral5-add-MTP-3-speculative-decoding-and-Pixtral-.patch" \
  -o /tmp/nemochonk-patches/0005-mistral5-add-prompt-caching-snapshots-and-optional-r.patch "$BASE/0005-mistral5-add-prompt-caching-snapshots-and-optional-r.patch" \
  -o /tmp/nemochonk-patches/0006-mistral5-add-Flash-422B-architecture-support-and-gro.patch "$BASE/0006-mistral5-add-Flash-422B-architecture-support-and-gro.patch" \
  -o /tmp/nemochonk-patches/0007-mistral5-split-modules-and-Metal-shaders-under-600-l.patch "$BASE/0007-mistral5-split-modules-and-Metal-shaders-under-600-l.patch" \
  -o /tmp/nemochonk-patches/0008-mistral5-1M-DSA-parallel-topk-16-row-verify-copy_dra.patch "$BASE/0008-mistral5-1M-DSA-parallel-topk-16-row-verify-copy_dra.patch" \
  -o /tmp/nemochonk-patches/0009-mistral5-Metal-4.1-NAX-Q4a-Q8-decode-GPU-sampler-cou.patch "$BASE/0009-mistral5-Metal-4.1-NAX-Q4a-Q8-decode-GPU-sampler-cou.patch" \
  -o /tmp/nemochonk-patches/SHA256SUMS.txt "$BASE/SHA256SUMS.txt"
(cd /tmp/nemochonk-patches && grep '\.patch$' SHA256SUMS.txt | shasum -a 256 -c -)
git am /tmp/nemochonk-patches/000*.patch
```

### Option D: Apply the single combined unified diff

```bash
git checkout c44436b7a5c0c5775b97288384bca9780fcfc7b1
curl -sfL https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/feat-nemochonk-metal.diff | git apply --3way
```

## Commits (9)

| # | SHA | Subject | Changes | Size | Inspect / Download |
|---:|---|---|---|---:|---|
| 1 | `23532a347d` | Add native Metal Mistral 5 (NemoChonk) family and Tekken v15 support | 21 files, `+3,761 / -7` | `177 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2F0001-Add-native-Metal-Mistral-5-NemoChonk-family-and-Tekk.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0001-Add-native-Metal-Mistral-5-NemoChonk-family-and-Tekk.patch) |
| 2 | `8630deaf78` | mistral5: optimize Metal 4 NAX prefill and concurrent/Q8 decode | 6 files, `+3,492 / -614` | `237 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2F0002-mistral5-optimize-Metal-4-NAX-prefill-and-concurrent.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0002-mistral5-optimize-Metal-4-NAX-prefill-and-concurrent.patch) |
| 3 | `62ef61e291` | Enable xgrammar structured output and Mistral v15 tool grammar | 6 files, `+110 / -13` | `16 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2F0003-Enable-xgrammar-structured-output-and-Mistral-v15-to.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0003-Enable-xgrammar-structured-output-and-Mistral-v15-to.patch) |
| 4 | `c6937527ce` | mistral5: add MTP-3 speculative decoding and Pixtral vision encoder | 8 files, `+3,004 / -239` | `195 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2F0004-mistral5-add-MTP-3-speculative-decoding-and-Pixtral-.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0004-mistral5-add-MTP-3-speculative-decoding-and-Pixtral-.patch) |
| 5 | `6c49255154` | mistral5: add prompt caching snapshots and optional-reasoning thinking_budget | 10 files, `+404 / -32` | `37 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2F0005-mistral5-add-prompt-caching-snapshots-and-optional-r.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0005-mistral5-add-prompt-caching-snapshots-and-optional-r.patch) |
| 6 | `38930b63a7` | mistral5: add Flash 422B architecture support and group-32 Q4 decode path | 11 files, `+2,053 / -292` | `132 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2F0006-mistral5-add-Flash-422B-architecture-support-and-gro.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0006-mistral5-add-Flash-422B-architecture-support-and-gro.patch) |
| 7 | `09e726937b` | mistral5: split modules and Metal shaders under 600-line lean cap | 35 files, `+7,129 / -6,900` | `669 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2F0007-mistral5-split-modules-and-Metal-shaders-under-600-l.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0007-mistral5-split-modules-and-Metal-shaders-under-600-l.patch) |
| 8 | `425299932d` | mistral5: 1M DSA parallel topk, 16-row verify + copy_drafts, draft shortlist, c2 GEMV, affine Q4a, opt-in IK8 | 18 files, `+1,438 / -252` | `129 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2F0008-mistral5-1M-DSA-parallel-topk-16-row-verify-copy_dra.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0008-mistral5-1M-DSA-parallel-topk-16-row-verify-copy_dra.patch) |
| 9 | `778434d913` | mistral5: Metal 4.1 NAX Q4a/Q8 decode, GPU sampler, coupled MTP, 1M DSA NAX, double-buffered MoE & vision NAX | 25 files, `+2,250 / -489` | `221 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2F0009-mistral5-Metal-4.1-NAX-Q4a-Q8-decode-GPU-sampler-cou.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0009-mistral5-Metal-4.1-NAX-Q4a-Q8-decode-GPU-sampler-cou.patch) |

### Summary of key changes

- **Commit 1 (`23532a347d`)**: Adds `zig/src/families/mistral5/` (`config.zig`, `model.zig`, `kernels.zig`, `backend.zig`, `mistral5.metal`), `zig/src/core/tokenizer/tekken.zig` (Tekken v15 tokenizer/renderer), `zig/src/server/mistral5_text.zig`, `zig/src/server/tool_mistral.zig`, `zig/src/native/mistral5_metal.zig`, and `zig/tests/mistral5_smoke.zig`. Supports 72-layer / 40-block hybrid layout (`M`/`*`/`E`/`-`), 512 routed MXFP4 experts (top-10, latent `768`, shortcut MoE), 1 shared expert, DSA (`topk=2048`), GDP (Gated Delta Product, 3 Householder transforms), and 3-stream wide residuals.
- **Commit 2 (`8630deaf78`)**: Adds Metal 4 NAX BF16/MXFP4/MQA/DSA kernels, chunked WY GDP prefill, concurrent compute encoding, on-the-fly group-64 Q8 dense decode weights (`TF_M5_Q8=1`, keeping BF16 for NAX prefill), and `zig/tests/mistral5_bench.zig`.
- **Commit 3 (`62ef61e291`)**: Adds optional `Text.grammar_tokenizer_json` synthesis (GPT-2 ByteLevel HF `tokenizer.json` from Tekken v15, preserving `</s>`, `[TOOL_CALLS]`, and `[ARGS]`), uses `Text.vocabSize()` in `Server.compilerFor` (no `config.json` required), adds `.mistral` tool grammar style (`[TOOL_CALLS]name[ARGS]{...}`), sets `mistral5_metal` `Info.structures = true`, and passes both `thinking` and `reasoning` to `checkFeatures` so reasoning-optional backends do not defer grammar activation when thinking is off.
- **Commit 4 (`c6937527ce`)**:
  - **MTP-3 speculative decoding**: Loads `mtp_layers.0` (`depth=3`, `1.74 GiB`), exact `M=1..4` batched verification, deferred `keepSlot` state rollback blit inside the next `forwardSlotEx` command buffer, post-norm `h` for both `d=0` and `d>=1`, group-32 Q4 draft-only `lm_head` (`m5_q4_quant` / `m5_q4_mv_f32_c1`, `0.417-0.431 ms` / `1,052-1,086 GB/s`), and deterministic chunked prefix-sum compaction in `m5_dsa_topk` plus a separate `threadgroup float tgv[8]` accumulator in `m5_layernorm` to eliminate WAR races.
  - **Pixtral 30-layer ViT**: Loads vision weights (`3.11 GiB` + `0.71 GiB` scratch for up to `12,100` patches), `m5_vis_attn_nax` Metal 4 NAX FlashAttention, `2x2` channel-first `patch_merger`, `gelu_tanh`, `[IMG]`/`[IMG_BREAK]`/`[IMG_END]` row markers, `m5_scatter_vis_wide`, and v15 template single-trailing-image reordering.
- **Commit 5 (`6c49255154`)**:
  - **Prompt caching snapshots (`snapshot.zig`, `backend.zig`, `mistral5_metal.zig`)**: Adds GPU blit snapshots of GDP `ssm`/`conv`, full-attention KV/indexer prefixes, and optional MTP KV/indexer prefixes (`~25 MiB + 11.25 KiB/tok`) tracked in a dedicated `snap_resident` Metal 4 residency set. Wires `api.prompt_cache.Store` (`lookahead = 1`, `chunk = 2048`, `warm = .on`, `min_prompt = 0`, `repeat_min = 1`) via `cache_fit.budgetBeside` and `advertiseCache`, cuts prefill at `chunks` and `reuse.marks`, calls `reuse.hook` and `keepInterruptedPrefill`, skips ViT re-encoding for images strictly before the restored prefix, keeps prefill tail rows on BF16 (`allow_q8 = false` in `step`), and validates MTP presence and lookahead token on restore (`Mistral5SnapshotNoMtp` falls back cleanly to cold prefill).
  - **Optional-reasoning `thinking_budget` (`engine_request.zig`, `lane_stream.zig`, `lanes/stream.zig`, `lanes/preempt.zig`, `server.zig`, `chat.zig`)**: Adds optional `think_start` token gating for `reasoning_optional` families so `thinking_budget` arms only when `[THINK]` is emitted at token 0 and counts tokens after it (including inside the first speculative verify batch), preventing spurious `[/THINK]` injection on direct answers. Enables `.thinking_budget = true` on `mistral5_metal.zig` and adds a `stream.zig` regression test covering direct, mid-batch cut, and natural-close paths.

- **Commit 6 (`38930b63a7`)**: Adds Mistral 5 Flash 422B architecture support (variable `dsa_n_heads`, sequential MTP MoE, `num_householder=1`), `m5_mxfp4_ver_w1/w2` verify MXFP4 kernels, fused `m5_gdp_recur_gated`, and `group-32` symmetric Q4 decode modes (`TF_M5_Q8=4/5/6`).
- **Commit 7 (`09e726937b`)**: Splits `mistral5.metal` into 10 modular shaders and `backend.zig` into cohesive modules under the 600-line lean cap, passing `zig fmt`, `pr_check.py`, `env_names.py`, and `test-metal-lint-host`.
- **Commit 8 (`425299932d`)**: Adds multi-TG parallel deterministic 1M DSA radix top-k and shared-`ik_cache` multi-row scores (`metal_dsa_long.metal`, 12.1x faster 1M DSA, 5.26x faster 1M decode), opt-in INT8 `ik_cache` (`TF_M5_IK_Q8=1`), `M=1..16` verify windows + `copy_drafts=true` (`TF_M5_COPY_DRAFTS`), `65K` draft-only affine Q4a `lm_head` shortlist (`TF_M5_DRAFT_VOCAB`), `M=1` `c2` GEMV + `K % 64 == 0` Q8 alignment (`up_proj`), and affine Q4a decode backbone mode (`TF_M5_Q4=1` / `TF_M5_Q8=7`, `metal_linear_q4a.metal`).
- **Commit 9 (`778434d913`)**:
  - **Metal 4.1 Native NAX Q4a & Q8 Decode (`metal_linear_nax_quant.metal`):** Adds `bfloat x uint4b_format` (`BM=8/16`, `NT=16/32`, `SK=4/8`) and `bfloat x int8_t` (`m5_q8_nax8_f32_t4` / `m5_q8_nax_f32_t4` 0-barrier 4-tile/TG `lm_head`) with zero-barrier producer-fused `SUMS32` buffers across wide norms, GDP, MQA, MoE combine, and Q4a activations (`1.73x` faster `M=16` verify, `2.66x` faster `M=16` `lm_head`, bit-exact `max_abs=0.000e0` across `M=1..16`).
  - **GPU Sampling + FP32 Grammar Mask + Coupled MTP (`metal_verify_opt.metal`, `forward.zig`, `mtp.zig`, `lanes_adapter.zig`, `backend.zig`):** Wires `tf_sample_full_f32` and `m5_grammar_mask_f32` directly in `forwardSlotEx`, adds coupled GPU-sampled MTP drafting with `m5_picked_prob_f32`, fused greedy MTP `m5_q4a_lm_top1_part` + `m5_top1_prob_reduce`, `VTable.probabilities`, and calibrated NAX `lanes.Facts` (`draft_probabilities`, `root_copies`, `lone_cost_tile=4`, exact NAX `win_costs`).
  - **Decode & 1M DSA NAX Polish (`metal_dsa.metal`, `metal_dsa_long.metal`, `metal_gdp.metal`, `metal_moe_decode.metal`):** Adds fused single-TG `m5_route_topk_plan`, 192-TG `m5_gdp_recur_r2[_save]` for `rows >= 4`, 0-ULP `half2` `0x6400` 4-bit nibble unpack, quantized MTP `wk`/`wq_b`, `M=1` `c1` + unrolled `COLS=1` verify MXFP4 kernels, Metal 4 NAX DSA indexer scores for `M=1..16` at `max_kv >= 16384` (`relaxed_precision=false`, native `bfloat x int8_t` `m5_dsa_scores_nax_ik8_i8`, `exact=true mm=0` at 1M: `1.96x-3.33x` BF16 / `2.65x-4.83x` IK8), and 80-partition parallel top-k.
  - **Prefill & Vision NAX (`metal_moe_nax.metal`, `metal_mtp_vis.metal`):** Double-buffers `m5_mxfp4_nax` / `m5_mxfp4_nax64` (`Xs[2]+Ws_tg[2]` Option A cooperative FP4 dequant: `78.59 TFLOPS` `w1`, `59.00 TFLOPS` `w2`, `8,045.5 tok/s` `prefill_4096`) and shares K/V across 4 SGs in `m5_vis_attn_nax` (`1.43x` faster at `1540px`). Keeps `TF_M5_Q4=2` (`g64`) and `TF_M5_Q4=3` (`q4a_lm`) opt-in while preserving `TF_M5_Q4=1` default quality.

## Full Source Files (`57` Files, `+13,791 / -41`)

All `57` added or modified files in `feat/nemochonk-metal` at `778434d913` are mirrored verbatim under [`source/`](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&dir=source) (every file under the 600-line lean cap, viewable inline without cloning). Only `41` existing lines were deleted across shared TensorFold files; the rest of the branch is additive under `zig/src/families/mistral5/` (`28` modular `.zig` + `.metal` files), `zig/src/core/tokenizer/tekken.zig`, `zig/src/server/mistral5_text.zig`, `zig/src/server/tool_mistral.zig`, `zig/src/native/mistral5_metal.zig`, and `zig/tests/mistral5_*.zig`.

## Verification & Upstream Notes

- **Speculative, rollback, & GPU sampler parity (`tf-m5-bench --verify`, `778434d913`):** Passed with `max_abs=0.000e0` across `M=1..16` verify windows and deferred rollbacks (`keep=1, 3, 7, 15`), GPU sampler parity (`0/0` mismatches), greedy MTP (`code 277.0 tok/s`, `reason 244.8 tok/s`), and coupled sampled MTP (`T=1.0, min_p=0.005`, exact parity, `code_samp 261.7 tok/s`, `reason_samp 250.4 tok/s`).
- **1M-context DSA parity & timing (`tf-m5-bench --long`, `778434d913`):** Passed with `exact=true mm=0` across `16K`, `262K`, and `1,048,560` tokens for `M=1, 4, 8` on both BF16 `ik_cache` (`0.459 / 0.466 / 0.494 ms` scores, `1.96x-3.33x` faster for `M=4/8`) and `TF_M5_IK_Q8=1` native `bfloat x int8_t` NAX `ik_cache` (`0.340 / 0.347 / 0.345 ms` scores, `2.65x-4.83x` faster for `M=4/8`).
- **Lints & host tests:** `zig fmt --check`, `tools/pr_check.py` (`0` errors, `0` new lean/cycle findings), `tools/zig/env_names.py` (`0` Mistral 5 issues), `zig build test-metal-lint-host` (`29/29 OK`), and Metal 4.1 lint on `metal_linear_nax_quant.metal` (`0` errors) all passed.
- **Release build:** `zig build native -Doptimize=ReleaseFast` succeeded (`tensorfold-native` SHA-256 `248bef7c086ba0a4c4739e2eab205ef0c7bdf2a3860ff9492052ee878b752ccb`).
- **Full 1M qualification runs:** See [Run `20261219-181228-logic` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-181228-logic/) (`778434d913`: `10/10` logic off at `215.0 tok/s` & `10/10` logic on at `217.4 tok/s`, `40/50` GSM8K at `239.3 tok/s` / `32s` with `0` cut, `37/57` MMLU at `164.8 tok/s` / `19s`, `6/6` vision at `142.9 tok/s`, `18/18` structured with `12/12` drafted == plain parity, `230.3` vs `140.9 tok/s` wall-clock speculative (`1.63x`, peak `structured` `308.3 tok/s` / `2.09x`) with `4/4` exact greedy parity and `2.28 tok/round`, Hermes PASS in `6.4s` with `88.5%` warm cache and `0.42s` avg TTFT) and [Run `20261219-181510-prefill-1m` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-181510-prefill-1m/) (`35K` `7,140.2 tok/s`, `131K` `6,524.3 tok/s`, `262K` `5,623.4 tok/s`, `524K` `4,229.3 tok/s`, `1M` `2,878.8 tok/s`, and 1M decode at `176.5 tok/s`, `5.71x` faster than baseline).
- **Upstream PR note**: Upstream maintainers can inspect, cherry-pick, or split `feat/nemochonk-metal` from `https://github.com/cantkow/TensorFold`, the public patches, or `https://recipes.c21r.com/git/TensorFold.git` above.
