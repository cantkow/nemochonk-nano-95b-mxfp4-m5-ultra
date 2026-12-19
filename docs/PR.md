# TensorFold PR Patch, Diff & Source (`feat/nemochonk-metal`)

Full native Metal 4 implementation of the **Mistral 5 (`mistral5`)** family for **Mistral 5 Nano Preview (`mistralai/NemoChonk-Nano-95B-A7B-Preview`, MXFP4/BF16)**, hosted directly on **`recipes.c21r.com`** (all source files, patches, and cloneable Git history are also mirrored publicly here).

| Field | Value |
|---|---|
| **Upstream base** | [`ashhart/TensorFold`](https://github.com/ashhart/TensorFold) @ `c44436b7a5c0c5775b97288384bca9780fcfc7b1` (`2026-12-17`) |
| **Branch / head** | `feat/nemochonk-metal` @ `425299932d5b50ba7fdc1ef261ecba7c98726639` |
| **Public Git clone URL** | `https://recipes.c21r.com/git/TensorFold.git` (Smart HTTP, unauthenticated) |
| **Commits** | `8` (`55 files changed, 12030 insertions(+), 41 deletions(-)`) |
| **Combined unified diff** | [View Diff Inline](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2Ffeat-nemochonk-metal.diff) (`579 KB`, `12,715` lines) / [Download Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/feat-nemochonk-metal.diff) |
| **Changed/added source files** | [Browse `source/` (`55` files)](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&dir=source) |
| **Recipe tarball (all files)** | [Download `.tar.gz`](https://recipes.c21r.com/archives/nemochonk-nano-95b-mxfp4-m5-ultra.tar.gz) |
| **Patch checksums** | [SHA256SUMS.txt](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/SHA256SUMS.txt) |
| **Built binary SHA-256** | `32a9ac7ef483b8585034f9642bba37c06bee4ef6aba09c24a0c4c5fe6388c206` |

*(Note: Latest qualification runs `20261219-073001-logic` and `20261219-073346-prefill-1m` executed against `425299932d`. Earlier 1M run `20261218-025800-logic` executed against `6c49255154`, `20261218-011629-logic` and `20261218-012002-prefill-1m` against `c6937527ce`, and `20261218-000030-logic` against `92543f85dc`.)*

## How to Clone or Apply

### Option A: Clone the full TensorFold branch directly from `recipes.c21r.com` (no auth)

```bash
git clone --branch feat/nemochonk-metal --single-branch https://recipes.c21r.com/git/TensorFold.git TensorFold-nemochonk
cd TensorFold-nemochonk
git checkout 425299932d5b50ba7fdc1ef261ecba7c98726639
```

### Option B: Fetch into an existing upstream `ashhart/TensorFold` checkout

```bash
git fetch https://recipes.c21r.com/git/TensorFold.git feat/nemochonk-metal
git log --oneline --stat c44436b7a5..FETCH_HEAD
git diff c44436b7a5..FETCH_HEAD
```

### Option C: Apply the 8 `git format-patch` commits (preserves commit history)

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
  -o /tmp/nemochonk-patches/SHA256SUMS.txt "$BASE/SHA256SUMS.txt"
(cd /tmp/nemochonk-patches && grep '\.patch$' SHA256SUMS.txt | shasum -a 256 -c -)
git am /tmp/nemochonk-patches/000*.patch
```

### Option D: Apply the single combined unified diff

```bash
git checkout c44436b7a5c0c5775b97288384bca9780fcfc7b1
curl -sfL https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/feat-nemochonk-metal.diff | git apply --3way
```

## Commits (8)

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

## Full Source Files (`55` Files, `+12,030 / -41`)

All `55` added or modified files in `feat/nemochonk-metal` at `425299932d` are mirrored verbatim under [`source/`](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&dir=source) (every file under the 600-line lean cap, viewable inline without cloning). Only `41` existing lines were deleted across shared TensorFold files; the rest of the branch is additive under `zig/src/families/mistral5/` (`26` modular `.zig` + `.metal` files), `zig/src/core/tokenizer/tekken.zig`, `zig/src/server/mistral5_text.zig`, `zig/src/server/tool_mistral.zig`, `zig/src/native/mistral5_metal.zig`, and `zig/tests/mistral5_*.zig`.

## Verification & Upstream Notes

- **Speculative & rollback parity (`tf-m5-bench --verify`, `425299932d`)**: Passed with `max_abs=0.000e0` across `M=1..16` verify windows and deferred rollbacks (`keep=1, 3, 7, 15`) on `TF_M5_Q8=1`, `TF_M5_Q4=1` (affine Q4a), and `TF_M5_Q8=5` (`q4_aggr`) across `short`, `cross128`, `cross2048`, and `15x cross2048_repeat`.
- **1M-context DSA parity & timing (`tf-m5-bench --long`, `425299932d`)**: Passed with `exact=true mm=0` across `16K`, `262K`, and `1,048,560` tokens for `M=1, 4, 8` on both BF16 `ik_cache` and `TF_M5_IK_Q8=1` INT8 `ik_cache` (`0.481 ms` scores + `0.259 ms` top-k = `0.740 ms` per layer at 1M `M=1`, `12.1x` faster than single-TG baseline).
- **Lints & host tests**: `zig fmt --check`, `tools/pr_check.py` (`0` errors, `0` new lean findings), `tools/zig/env_names.py --check` (`0` Mistral 5 issues), and `zig build test-metal-lint-host` (`29/29 OK`) all passed.
- **Release build**: `zig build native -Doptimize=ReleaseFast` succeeded (`tensorfold-native` SHA-256 `32a9ac7ef483b8585034f9642bba37c06bee4ef6aba09c24a0c4c5fe6388c206`).
- **Full 1M qualification runs**: See [Run `20261219-073001-logic` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-073001-logic/) (`425299932d`: `10/10` logic off at `200.4 tok/s` & `10/10` logic on at `196.8 tok/s`, `40/50` GSM8K at `230.1 tok/s`, `37/57` MMLU at `146.1 tok/s`, `6/6` vision at `142.2 tok/s`, `18/18` structured at `176.9 tok/s` with `12/12` drafted == plain parity, `205.3` vs `142.4 tok/s` wall-clock MTP-3 with `4/4` exact greedy parity, Hermes PASS in `6.5s` with `88.6%` warm cache and `0.43s` avg TTFT) and [Run `20261219-073346-prefill-1m` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261219-073346-prefill-1m/) (`1,023,681` tokens prefill at `2,913.9 tok/s` / `351.3s`, `+47.8%` faster, and 1M decode at `162.5 tok/s`, `5.26x` faster).
- **Upstream PR note**: Upstream maintainers can inspect, cherry-pick, or split `feat/nemochonk-metal` from `https://github.com/cantkow/TensorFold`, the public patches, or `https://recipes.c21r.com/git/TensorFold.git` above.
