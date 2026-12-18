# TensorFold PR Patch & Diff (`feat/nemochonk-metal`)

Full native Metal 4 implementation of the **Mistral 5 (`mistral5`)** family for **Mistral 5 Nano Preview (`mistralai/NemoChonk-Nano-95B-A7B-Preview`, MXFP4/BF16)**, mirrored directly on `recipes.c21r.com` so maintainers and contributors can clone, fetch, inspect, or apply every commit even when GitHub web views for `BobClawblaw` are unavailable.

| Field | Value |
|---|---|
| **Upstream base** | `ashhart/TensorFold` @ `c44436b7a5c0c5775b97288384bca9780fcfc7b1` (`2026-12-17`) |
| **Fork branch / head** | `BobClawblaw/TensorFold` `feat/nemochonk-metal` @ `c6937527ce097c9889002a49d41ee63b0017b6ea` |
| **Git Smart HTTP mirror** | https://recipes.c21r.com/git/TensorFold.git |
| **Commits** | `4` (`25 files changed, 9512 insertions(+), 18 deletions(-)`) |
| **Combined unified diff** | [View Inline](https://github.com/BobClawblaw/nemochonk-nano-95b-mxfp4-m5-ultra/blob/main/patches/feat-nemochonk-metal.diff) (`456 KB`, `9,863` lines) / [Download Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/feat-nemochonk-metal.diff) |
| **Checksums** | [SHA256SUMS.txt](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/SHA256SUMS.txt) |
| **Built binary SHA-256** | `ae9711a9b3b24958bb9aac724152580facd68a661b6cce1ba5a64ededfc5a361` |

*(Note: Qualification run `20261218-000030-logic` executed against `92543f85dc`. Commit `c6937527ce` is an identical 4-commit stack except that a hardcoded local path fallback in `zig/tests/mistral5_smoke.zig` was replaced with a required CLI argument, leaving `tensorfold-native` byte-identical.)*

## How to Clone or Apply

### Option A: Clone the branch from the Cloudflare Git Smart HTTP mirror

```bash
git clone --branch feat/nemochonk-metal --single-branch https://recipes.c21r.com/git/TensorFold.git TensorFold-nemochonk
cd TensorFold-nemochonk
git checkout c6937527ce097c9889002a49d41ee63b0017b6ea
```

### Option B: Fetch directly into an existing `ashhart/TensorFold` checkout

```bash
git fetch https://recipes.c21r.com/git/TensorFold.git feat/nemochonk-metal
git log --oneline --stat c44436b7a5..FETCH_HEAD
git diff c44436b7a5..FETCH_HEAD
```

### Option C: Apply the 4 `git format-patch` commits (preserves commit history and authors)

From a checkout of `ashhart/TensorFold` at `c44436b7a5c0c5775b97288384bca9780fcfc7b1`:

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

Every `.patch` file is under 512 KB and opens directly in the recipe page's inline diff viewer with syntax coloring and one-click copy.

| # | SHA | Subject | Changes | Size | Inspect / Download |
|---:|---|---|---|---:|---|
| 1 | `23532a347d` | Add native Metal Mistral 5 (NemoChonk) family and Tekken v15 support | 21 files, `+3,761 / -7` | `177 KB` | [View](https://github.com/BobClawblaw/nemochonk-nano-95b-mxfp4-m5-ultra/blob/main/patches/0001-Add-native-Metal-Mistral-5-NemoChonk-family-and-Tekk.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0001-Add-native-Metal-Mistral-5-NemoChonk-family-and-Tekk.patch) |
| 2 | `8630deaf78` | mistral5: optimize Metal 4 NAX prefill and concurrent/Q8 decode | 6 files, `+3,492 / -614` | `237 KB` | [View](https://github.com/BobClawblaw/nemochonk-nano-95b-mxfp4-m5-ultra/blob/main/patches/0002-mistral5-optimize-Metal-4-NAX-prefill-and-concurrent.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0002-mistral5-optimize-Metal-4-NAX-prefill-and-concurrent.patch) |
| 3 | `62ef61e291` | Enable xgrammar structured output and Mistral v15 tool grammar | 6 files, `+110 / -13` | `16 KB` | [View](https://github.com/BobClawblaw/nemochonk-nano-95b-mxfp4-m5-ultra/blob/main/patches/0003-Enable-xgrammar-structured-output-and-Mistral-v15-to.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0003-Enable-xgrammar-structured-output-and-Mistral-v15-to.patch) |
| 4 | `c6937527ce` | mistral5: add MTP-3 speculative decoding and Pixtral vision encoder | 8 files, `+3,004 / -239` | `195 KB` | [View](https://github.com/BobClawblaw/nemochonk-nano-95b-mxfp4-m5-ultra/blob/main/patches/0004-mistral5-add-MTP-3-speculative-decoding-and-Pixtral-.patch) / [Raw](https://recipes.c21r.com/raw/nemochonk-nano-95b-mxfp4-m5-ultra/patches/0004-mistral5-add-MTP-3-speculative-decoding-and-Pixtral-.patch) |

### Summary of key changes

- **Commit 1 (`23532a347d`)**: Adds `zig/src/families/mistral5/` (`config.zig`, `model.zig`, `kernels.zig`, `backend.zig`, `mistral5.metal`), `zig/src/core/tokenizer/tekken.zig` (Tekken v15 tokenizer/renderer), `zig/src/server/mistral5_text.zig`, `zig/src/server/tool_mistral.zig`, `zig/src/native/mistral5_metal.zig`, and `zig/tests/mistral5_smoke.zig`. Supports 72-layer / 40-block hybrid layout (`M`/`*`/`E`/`-`), 512 routed MXFP4 experts (top-10, latent `768`, shortcut MoE), 1 shared expert, DSA (`topk=2048`), GDP (Gated Delta Product, 3 Householder transforms), and 3-stream wide residuals.
- **Commit 2 (`8630deaf78`)**: Adds Metal 4 NAX BF16/MXFP4/MQA/DSA kernels, chunked WY GDP prefill, concurrent compute encoding, on-the-fly group-64 Q8 dense decode weights (`TF_M5_Q8=1`, keeping BF16 for NAX prefill), and `zig/tests/mistral5_bench.zig`.
- **Commit 3 (`62ef61e291`)**: Adds optional `Text.grammar_tokenizer_json` synthesis (GPT-2 ByteLevel HF `tokenizer.json` from Tekken v15, preserving `</s>`, `[TOOL_CALLS]`, and `[ARGS]`), uses `Text.vocabSize()` in `Server.compilerFor` (no `config.json` required), adds `.mistral` tool grammar style (`[TOOL_CALLS]name[ARGS]{...}`), sets `mistral5_metal` `Info.structures = true`, and passes both `thinking` and `reasoning` to `checkFeatures` so reasoning-optional backends do not defer grammar activation when thinking is off.
- **Commit 4 (`c6937527ce`)**:
  - **MTP-3 speculative decoding**: Loads `mtp_layers.0` (`depth=3`, `1.74 GiB`), exact `M=1..4` batched verification, deferred `keepSlot` state rollback blit inside the next `forwardSlotEx` command buffer, post-norm `h` for both `d=0` and `d>=1`, group-32 Q4 draft-only `lm_head` (`m5_q4_quant` / `m5_q4_mv_f32_c1`, `0.417-0.431 ms` / `1,052-1,086 GB/s`), and deterministic chunked prefix-sum compaction in `m5_dsa_topk` plus a separate `threadgroup float tgv[8]` accumulator in `m5_layernorm` to eliminate WAR races.
  - **Pixtral 30-layer ViT**: Loads vision weights (`3.11 GiB` + `0.71 GiB` scratch for up to `12,100` patches), `m5_vis_attn_nax` Metal 4 NAX FlashAttention, `2x2` channel-first `patch_merger`, `gelu_tanh`, `[IMG]`/`[IMG_BREAK]`/`[IMG_END]` row markers, `m5_scatter_vis_wide`, and v15 template single-trailing-image reordering.

## Diffstat (`25` Files, `+9,512 / -18`)

```text
 zig/build/metal_targets.zig              |   40 +
 zig/src/core/tokenizer/tekken.zig        |  345 +++
 zig/src/core/tokenizer/tokenizer.zig     |    1 +
 zig/src/families/mistral5/backend.zig    | 2238 ++++++++++++++++++
 zig/src/families/mistral5/config.zig     |  308 +++
 zig/src/families/mistral5/kernels.zig    |  308 +++
 zig/src/families/mistral5/mistral5.metal | 3812 ++++++++++++++++++++++++++++++
 zig/src/families/mistral5/mistral5.zig   |    5 +
 zig/src/families/mistral5/model.zig      |  596 +++++
 zig/src/native/metal.zig                 |    1 +
 zig/src/native/metal_families.zig        |    1 +
 zig/src/native/mistral5_metal.zig        |  294 +++
 zig/src/server/chat.zig                  |    2 +-
 zig/src/server/chat_generation.zig       |    7 +-
 zig/src/server/hf_text.zig               |   22 +-
 zig/src/server/main.zig                  |    2 +-
 zig/src/server/mistral5_text.zig         |  458 ++++
 zig/src/server/model_text.zig            |    9 +
 zig/src/server/server.zig                |   16 +-
 zig/src/server/stream_tool_bridge.zig    |    2 +-
 zig/src/server/tool_grammar.zig          |   32 +-
 zig/src/server/tool_mistral.zig          |  136 ++
 zig/src/tensorfold.zig                   |    1 +
 zig/tests/mistral5_bench.zig             |  832 +++++++
 zig/tests/mistral5_smoke.zig             |   62 +
 25 files changed, 9512 insertions(+), 18 deletions(-)
```

Notice only `18` existing lines were modified across shared TensorFold files (`chat.zig`, `chat_generation.zig`, `hf_text.zig`, `main.zig`, `server.zig`, `stream_tool_bridge.zig`, `tool_grammar.zig`); the rest of the branch is additive under `mistral5/` and `tekken.zig`.

## Verification & Upstream Notes

- **Speculative parity (`tf-m5-bench --verify`)**: Passed with `max_abs=0.000e0` on both `TF_M5_Q8=1` (Q8/Q4) and `TF_M5_Q8=0` (BF16) across `short`, `rollback` (`keep=1..3`), `cross128`, `cross2048`, and `15x cross2048_repeat`.
- **Vision parity (`12x12` = 144 patches, 30-layer ViT NAX vs fallback)**: `max_abs=0.02734`, `rel_rmse=0.02598`, `nonfinite=0`. Median encode times: `336x336` (`576 -> 144 tok`) `24.3 ms`, `896x896` (`4,096 -> 1,024 tok`) `271.4 ms`, `1540x1540` (`12,100 -> 3,025 tok`) `1,749.5 ms`.
- **Vision + MTP-3 greedy parity**: Verified exact match (`exact=True`) on `object-count` (`113` tok) and `multi-image-compare` (`50` tok).
- **Grammar unit tests**: `zig build test-grammar-tools -Dxgrammar=<xgrammar-v0.2.8>` passed.
- **Smoke target & release build**: `zig build tf-m5-smoke -Doptimize=ReleaseFast` and `zig build native -Doptimize=ReleaseFast` both succeeded (`tensorfold-native` SHA-256 `ae9711a9b3b24958bb9aac724152580facd68a661b6cce1ba5a64ededfc5a361`).
- **Full qualification run**: See [Run `20261218-000030-logic` Dossier](https://recipes.c21r.com/target/nemochonk-nano-95b-mxfp4-m5/20261218-000030-logic/) (`10/10` logic off & on, `6/6` vision, `18/18` structured with `12/12` drafted == plain parity, `177.5` vs `115.6 tok/s` `1.54x` MTP-3 with `4/4` exact greedy parity, `6,807 tok/s` cold prefill at 17.5K, Hermes PASS in `17.9s`).
- **Upstream PR note**: No PR has been opened yet against `ashhart/TensorFold`; `feat/nemochonk-metal` is published here as a clean 4-commit stack atop `c44436b7a5` for upstream maintainers to inspect, cherry-pick, or split into smaller PRs.
