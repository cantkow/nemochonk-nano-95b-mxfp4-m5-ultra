# TensorFold PR Patch, Diff & Source (`feat/nemochonk-metal`)

Full native Metal 4 implementation of the **Mistral 5 (`mistral5`)** family for **Mistral 5 Nano Preview (`mistralai/NemoChonk-Nano-95B-A7B-Preview`, MXFP4/BF16)**, hosted directly on **`recipes.c21r.com`** (the `BobClawblaw` GitHub account is currently suspended, so all source files, patches, and cloneable Git history are served publicly here with no GitHub login or access required).

| Field | Value |
|---|---|
| **Upstream base** | [`ashhart/TensorFold`](https://github.com/ashhart/TensorFold) @ `c44436b7a5c0c5775b97288384bca9780fcfc7b1` (`2026-12-17`) |
| **Branch / head** | `feat/nemochonk-metal` @ `c6937527ce097c9889002a49d41ee63b0017b6ea` |
| **Public Git clone URL** | `https://recipes.c21r.com/git/TensorFold.git` (Smart HTTP, unauthenticated) |
| **Commits** | `4` (`25 files changed, 9512 insertions(+), 18 deletions(-)`) |
| **Combined unified diff** | [View Diff Inline](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2Ffeat-nemochonk-metal.diff) (`456 KB`, `9,863` lines) / [Download Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/feat-nemochonk-metal.diff) |
| **Changed/added source files** | [Browse `source/` (`25` files, `781 KB`)](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&dir=source) |
| **Recipe tarball (all files)** | [Download `.tar.gz`](https://recipes.c21r.com/archives/nemochonk-nano-95b-mxfp4-m5-ultra.tar.gz) |
| **Patch checksums** | [SHA256SUMS.txt](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/SHA256SUMS.txt) |
| **Built binary SHA-256** | `ae9711a9b3b24958bb9aac724152580facd68a661b6cce1ba5a64ededfc5a361` |

*(Note: Qualification run `20261218-000030-logic` executed against `92543f85dc`. Commit `c6937527ce` is an identical 4-commit stack except that a hardcoded local path fallback in `zig/tests/mistral5_smoke.zig` was replaced with a required CLI argument, leaving `tensorfold-native` byte-identical.)*

## How to Clone or Apply

### Option A: Clone the full TensorFold branch directly from `recipes.c21r.com` (no auth)

```bash
git clone --branch feat/nemochonk-metal --single-branch https://recipes.c21r.com/git/TensorFold.git TensorFold-nemochonk
cd TensorFold-nemochonk
git checkout c6937527ce097c9889002a49d41ee63b0017b6ea
```

### Option B: Fetch into an existing upstream `ashhart/TensorFold` checkout

```bash
git fetch https://recipes.c21r.com/git/TensorFold.git feat/nemochonk-metal
git log --oneline --stat c44436b7a5..FETCH_HEAD
git diff c44436b7a5..FETCH_HEAD
```

### Option C: Apply the 4 `git format-patch` commits (preserves commit history)

From a public checkout of `https://github.com/ashhart/TensorFold.git` at `c44436b7a5c0c5775b97288384bca9780fcfc7b1`:

```bash
BASE="https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches"
mkdir -p /tmp/nemochonk-patches
curl -sfL \
  -o /tmp/nemochonk-patches/0001-Add-native-Metal-Mistral-5-NemoChonk-family-and-Tekk.patch "$BASE/0001-Add-native-Metal-Mistral-5-NemoChonk-family-and-Tekk.patch" \
  -o /tmp/nemochonk-patches/0002-mistral5-optimize-Metal-4-NAX-prefill-and-concurrent.patch "$BASE/0002-mistral5-optimize-Metal-4-NAX-prefill-and-concurrent.patch" \
  -o /tmp/nemochonk-patches/0003-Enable-xgrammar-structured-output-and-Mistral-v15-to.patch "$BASE/0003-Enable-xgrammar-structured-output-and-Mistral-v15-to.patch" \
  -o /tmp/nemochonk-patches/0004-mistral5-add-MTP-3-speculative-decoding-and-Pixtral-.patch "$BASE/0004-mistral5-add-MTP-3-speculative-decoding-and-Pixtral-.patch" \
  -o /tmp/nemochonk-patches/SHA256SUMS.txt "$BASE/SHA256SUMS.txt"
(cd /tmp/nemochonk-patches && grep '\.patch$' SHA256SUMS.txt | shasum -a 256 -c -)
git am /tmp/nemochonk-patches/000*.patch
```

### Option D: Apply the single combined unified diff

```bash
git checkout c44436b7a5c0c5775b97288384bca9780fcfc7b1
curl -sfL https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/feat-nemochonk-metal.diff | git apply --3way
```

*(Both `git apply --check` and `git am 000*.patch` were verified cleanly on `c44436b7a5`, producing an identical tree to `c6937527ce`.)*

## Commits (4)

Every `.patch` file is under 512 KB and opens directly in the inline colorized diff viewer with one-click copy and download.

| # | SHA | Subject | Changes | Size | Inspect / Download |
|---:|---|---|---|---:|---|
| 1 | `23532a347d` | Add native Metal Mistral 5 (NemoChonk) family and Tekken v15 support | 21 files, `+3,761 / -7` | `177 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2F0001-Add-native-Metal-Mistral-5-NemoChonk-family-and-Tekk.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0001-Add-native-Metal-Mistral-5-NemoChonk-family-and-Tekk.patch) |
| 2 | `8630deaf78` | mistral5: optimize Metal 4 NAX prefill and concurrent/Q8 decode | 6 files, `+3,492 / -614` | `237 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2F0002-mistral5-optimize-Metal-4-NAX-prefill-and-concurrent.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0002-mistral5-optimize-Metal-4-NAX-prefill-and-concurrent.patch) |
| 3 | `62ef61e291` | Enable xgrammar structured output and Mistral v15 tool grammar | 6 files, `+110 / -13` | `16 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2F0003-Enable-xgrammar-structured-output-and-Mistral-v15-to.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0003-Enable-xgrammar-structured-output-and-Mistral-v15-to.patch) |
| 4 | `c6937527ce` | mistral5: add MTP-3 speculative decoding and Pixtral vision encoder | 8 files, `+3,004 / -239` | `195 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=patches%2F0004-mistral5-add-MTP-3-speculative-decoding-and-Pixtral-.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0004-mistral5-add-MTP-3-speculative-decoding-and-Pixtral-.patch) |

### Summary of key changes

- **Commit 1 (`23532a347d`)**: Adds `zig/src/families/mistral5/` (`config.zig`, `model.zig`, `kernels.zig`, `backend.zig`, `mistral5.metal`), `zig/src/core/tokenizer/tekken.zig` (Tekken v15 tokenizer/renderer), `zig/src/server/mistral5_text.zig`, `zig/src/server/tool_mistral.zig`, `zig/src/native/mistral5_metal.zig`, and `zig/tests/mistral5_smoke.zig`. Supports 72-layer / 40-block hybrid layout (`M`/`*`/`E`/`-`), 512 routed MXFP4 experts (top-10, latent `768`, shortcut MoE), 1 shared expert, DSA (`topk=2048`), GDP (Gated Delta Product, 3 Householder transforms), and 3-stream wide residuals.
- **Commit 2 (`8630deaf78`)**: Adds Metal 4 NAX BF16/MXFP4/MQA/DSA kernels, chunked WY GDP prefill, concurrent compute encoding, on-the-fly group-64 Q8 dense decode weights (`TF_M5_Q8=1`, keeping BF16 for NAX prefill), and `zig/tests/mistral5_bench.zig`.
- **Commit 3 (`62ef61e291`)**: Adds optional `Text.grammar_tokenizer_json` synthesis (GPT-2 ByteLevel HF `tokenizer.json` from Tekken v15, preserving `</s>`, `[TOOL_CALLS]`, and `[ARGS]`), uses `Text.vocabSize()` in `Server.compilerFor` (no `config.json` required), adds `.mistral` tool grammar style (`[TOOL_CALLS]name[ARGS]{...}`), sets `mistral5_metal` `Info.structures = true`, and passes both `thinking` and `reasoning` to `checkFeatures` so reasoning-optional backends do not defer grammar activation when thinking is off.
- **Commit 4 (`c6937527ce`)**:
  - **MTP-3 speculative decoding**: Loads `mtp_layers.0` (`depth=3`, `1.74 GiB`), exact `M=1..4` batched verification, deferred `keepSlot` state rollback blit inside the next `forwardSlotEx` command buffer, post-norm `h` for both `d=0` and `d>=1`, group-32 Q4 draft-only `lm_head` (`m5_q4_quant` / `m5_q4_mv_f32_c1`, `0.417-0.431 ms` / `1,052-1,086 GB/s`), and deterministic chunked prefix-sum compaction in `m5_dsa_topk` plus a separate `threadgroup float tgv[8]` accumulator in `m5_layernorm` to eliminate WAR races.
  - **Pixtral 30-layer ViT**: Loads vision weights (`3.11 GiB` + `0.71 GiB` scratch for up to `12,100` patches), `m5_vis_attn_nax` Metal 4 NAX FlashAttention, `2x2` channel-first `patch_merger`, `gelu_tanh`, `[IMG]`/`[IMG_BREAK]`/`[IMG_END]` row markers, `m5_scatter_vis_wide`, and v15 template single-trailing-image reordering.

## Full Source Files (`25` Files, `+9,512 / -18`)

Every file added (`12`) or modified (`13`) in `feat/nemochonk-metal` at `c6937527ce` is mirrored verbatim under [`source/`](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&dir=source) (`781 KB` total; largest file `168.7 KB`, all viewable inline without cloning):

| File | Status | Delta | Size | Source |
|---|---|---|---:|---|
| `zig/build/metal_targets.zig` | Modified | `+40 / -0` | `45.9 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fbuild%2Fmetal_targets.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/build/metal_targets.zig) |
| `zig/src/core/tokenizer/tekken.zig` | Added | `+345 / -0` | `12.9 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fcore%2Ftokenizer%2Ftekken.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/core/tokenizer/tekken.zig) |
| `zig/src/core/tokenizer/tokenizer.zig` | Modified | `+1 / -0` | `30.0 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fcore%2Ftokenizer%2Ftokenizer.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/core/tokenizer/tokenizer.zig) |
| `zig/src/families/mistral5/backend.zig` | Added | `+2238 / -0` | `105.8 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Ffamilies%2Fmistral5%2Fbackend.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/families/mistral5/backend.zig) |
| `zig/src/families/mistral5/config.zig` | Added | `+308 / -0` | `12.9 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Ffamilies%2Fmistral5%2Fconfig.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/families/mistral5/config.zig) |
| `zig/src/families/mistral5/kernels.zig` | Added | `+308 / -0` | `12.7 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Ffamilies%2Fmistral5%2Fkernels.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/families/mistral5/kernels.zig) |
| `zig/src/families/mistral5/mistral5.metal` | Added | `+3812 / -0` | `168.7 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Ffamilies%2Fmistral5%2Fmistral5.metal) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/families/mistral5/mistral5.metal) |
| `zig/src/families/mistral5/mistral5.zig` | Added | `+5 / -0` | `215 B` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Ffamilies%2Fmistral5%2Fmistral5.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/families/mistral5/mistral5.zig) |
| `zig/src/families/mistral5/model.zig` | Added | `+596 / -0` | `27.8 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Ffamilies%2Fmistral5%2Fmodel.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/families/mistral5/model.zig) |
| `zig/src/native/metal.zig` | Modified | `+1 / -0` | `40.8 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fnative%2Fmetal.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/native/metal.zig) |
| `zig/src/native/metal_families.zig` | Modified | `+1 / -0` | `14.9 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fnative%2Fmetal_families.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/native/metal_families.zig) |
| `zig/src/native/mistral5_metal.zig` | Added | `+294 / -0` | `12.3 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fnative%2Fmistral5_metal.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/native/mistral5_metal.zig) |
| `zig/src/server/chat.zig` | Modified | `+1 / -1` | `34.4 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fserver%2Fchat.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/server/chat.zig) |
| `zig/src/server/chat_generation.zig` | Modified | `+4 / -3` | `35.6 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fserver%2Fchat_generation.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/server/chat_generation.zig) |
| `zig/src/server/hf_text.zig` | Modified | `+20 / -2` | `33.9 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fserver%2Fhf_text.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/server/hf_text.zig) |
| `zig/src/server/main.zig` | Modified | `+1 / -1` | `26.6 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fserver%2Fmain.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/server/main.zig) |
| `zig/src/server/mistral5_text.zig` | Added | `+458 / -0` | `19.4 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fserver%2Fmistral5_text.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/server/mistral5_text.zig) |
| `zig/src/server/model_text.zig` | Modified | `+9 / -0` | `15.8 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fserver%2Fmodel_text.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/server/model_text.zig) |
| `zig/src/server/server.zig` | Modified | `+10 / -6` | `36.6 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fserver%2Fserver.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/server/server.zig) |
| `zig/src/server/stream_tool_bridge.zig` | Modified | `+1 / -1` | `6.4 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fserver%2Fstream_tool_bridge.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/server/stream_tool_bridge.zig) |
| `zig/src/server/tool_grammar.zig` | Modified | `+28 / -4` | `23.2 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fserver%2Ftool_grammar.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/server/tool_grammar.zig) |
| `zig/src/server/tool_mistral.zig` | Added | `+136 / -0` | `5.2 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Fserver%2Ftool_mistral.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/server/tool_mistral.zig) |
| `zig/src/tensorfold.zig` | Modified | `+1 / -0` | `17.5 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Fsrc%2Ftensorfold.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/src/tensorfold.zig) |
| `zig/tests/mistral5_bench.zig` | Added | `+832 / -0` | `38.4 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Ftests%2Fmistral5_bench.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/tests/mistral5_bench.zig) |
| `zig/tests/mistral5_smoke.zig` | Added | `+62 / -0` | `2.8 KB` | [View](https://recipes.c21r.com/recipe/nemochonk-nano-95b-mxfp4-m5-ultra/?tab=files&file=source%2Fzig%2Ftests%2Fmistral5_smoke.zig) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/source/zig/tests/mistral5_smoke.zig) |

Only `18` existing lines were modified across shared TensorFold files (`chat.zig`, `chat_generation.zig`, `hf_text.zig`, `main.zig`, `server.zig`, `stream_tool_bridge.zig`, `tool_grammar.zig`); the rest of the branch is additive under `mistral5/` and `tekken.zig`.

## Verification & Upstream Notes

- **Unauthenticated mirror clone:** Verified `GIT_TERMINAL_PROMPT=0 git clone --branch feat/nemochonk-metal --single-branch https://recipes.c21r.com/git/TensorFold.git` with an empty `HOME` and no GitHub credentials (`22,408` files checked out at `c6937527ce097c9889002a49d41ee63b0017b6ea`).
- **Speculative parity (`tf-m5-bench --verify`)**: Passed with `max_abs=0.000e0` on both `TF_M5_Q8=1` (Q8/Q4) and `TF_M5_Q8=0` (BF16) across `short`, `rollback` (`keep=1..3`), `cross128`, `cross2048`, and `15x cross2048_repeat`.
- **Vision parity (`12x12` = 144 patches, 30-layer ViT NAX vs fallback)**: `max_abs=0.02734`, `rel_rmse=0.02598`, `nonfinite=0`. Median encode times: `336x336` (`576 -> 144 tok`) `24.3 ms`, `896x896` (`4,096 -> 1,024 tok`) `271.4 ms`, `1540x1540` (`12,100 -> 3,025 tok`) `1,749.5 ms`.
- **Vision + MTP-3 greedy parity**: Verified exact match (`exact=True`) on `object-count` (`113` tok) and `multi-image-compare` (`50` tok).
- **Grammar unit tests**: `zig build test-grammar-tools -Dxgrammar=<xgrammar-v0.2.8>` passed.
- **Smoke target & release build**: `zig build tf-m5-smoke -Doptimize=ReleaseFast` and `zig build native -Doptimize=ReleaseFast` both succeeded (`tensorfold-native` SHA-256 `ae9711a9b3b24958bb9aac724152580facd68a661b6cce1ba5a64ededfc5a361`).
- **Full 1M qualification runs**: See [Run `20261218-011629-logic` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-011629-logic/) (`10/10` logic off & on, `6/6` vision, `18/18` structured with `12/12` drafted == plain parity, `179.9` vs `116.2 tok/s` `1.55x` MTP-3 with `4/4` exact greedy parity, `6,833 tok/s` cold prefill at 17.6K, Hermes PASS in `18.1s`) and [Run `20261218-012002-prefill-1m` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-012002-prefill-1m/) (`1,023,766` tokens at `1,971.0 tok/s`, plus `4/4` exact 50%-depth passkey recall at `131K`, `262K`, `525K`, and `1,008,070` tokens).
- **Upstream PR note**: No PR has been opened on `ashhart/TensorFold` because the `BobClawblaw` GitHub account is suspended. Upstream maintainers can inspect, cherry-pick, or split `feat/nemochonk-metal` directly from the public patches or `https://recipes.c21r.com/git/TensorFold.git` above.
