# Findings

> **Two experiment generations.** Sections 1 and 3–6 report the **early per-paper runs** (CF-P11,
> P13, P18, P19). Section 2 and the dev-13 tables report the **frozen 13-paper sweep**, which is the
> basis for model comparison. The same model can appear in both with different numbers. The sweep is
> **complete: 117/117 runs**.

All numbers below come from runs on the **development** split. The frozen 10-paper test split is
held out. Ground truth is not distributed with this repo, so the workbooks in `results/` carry
metrics only (`summary`, `per_column`); each is stamped with the GT filename and MD5 it was scored
against.

---

## 1. Chart-reading accuracy tracks image-token budget, not model size

Two papers in the dev split have tensile values that exist **only inside raster figures**:

- **CF-P18** — values printed as data labels on a 2008×716 bar chart. The string
  `MPa` appears **once** in the entire PDF text layer, in a literature-reference sentence.
- **CF-P11** — three OFAT sweeps plotted as curves. `MPa` appears **4 times** for
  **17** tensile values, so the text layer cannot be carrying them.

![UTS error by paper](figures/fig1_uts_error_by_paper.png)

*The same three models on three papers. Where the values are tabulated (left) every model is
within 1.5 %; where they are locked in figures the spread opens to 40 %. Gemma's hatched column on
the right is not missing data — it returned rows with every tensile value null.*

Pooled UTS error over both:

| model | image tokens/page | UTS MAPE | runs |
|---|---|---|---|
| gemma-3-27b-it | 256 (fixed 896×896) | **40.78 %** | 3 |
| mistral-small-3.1-24b | 1,030 | **18.78 %** | 6 |
| qwen3-vl-32b-instruct | ~2,900 (dynamic) | **3.48 %** | 12 |

![image-token budget](figures/fig2_image_token_budget.png)

Per paper:

| paper | model | row F1 | cell acc | UTS acc | UTS MAPE | runtime (min/run) |
|---|---|---|---|---|---|---|
| CF-P11 | gemma | 0.684 | 0.505 | 0.041 | 40.78 | 3.9 |
| | mistral | 0.926 | 0.863 | 0.207 | 28.08 | 3.7 |
| | **qwen** | **0.959** | 0.825 | **0.680** | **6.96** | 7.8 |
| CF-P18 | gemma | 0.000 | — | — | — | 4.1 |
| | mistral | 1.000 | 0.883 | 0.167 | 9.49 | 2.3 |
| | **qwen** | 0.889 | **1.000** | **1.000** | **0.00** | 4.5 |

**Why this is architectural rather than a capability ranking.** Gemma-3-27B is the *largest* model
in the roster and is the *least accurate* on these papers (it is not the slowest — see §4). Its CF-P18 output is the clearest evidence: it emitted the **correct
conditions**, with `tensile_strength = null` on **every row**. It found the experiment and could
not resolve the digits. Gemma 3 encodes any image as a fixed 256 tokens at 896×896; a 2008×716 chart downsampled
into that budget loses its labels. Mistral reads them approximately; Qwen transcribes them exactly.

**The contrast case.** **CF-P19** reports its results in a *table*
(`MPa` appears 15 times for 12 values). All three models matched **12/12 rows** with UTS MAPE
0.01–2.24 %. Same harness, same schema, same models — the only variable is where the numbers live.
This is what isolates figure-reading as the capability under test.

---

## 2. A frontier model reads these charts; the local VLMs do not

`claude-opus-5`, run through Claude Code over the same 13 papers with the same prompt and 3 repeats,
in two configurations that differ **only in tool access**:

| configuration | tools | runs | row F1 | cell | UTS acc | UTS MAPE | API cost |
|---|---|---|---|---|---|---|---|
| gemma | agentic view/note/submit | 39 | 0.573 | 0.798 | 0.761 | 5.20 | $0 · local |
| mistral | agentic view/note/submit | 39 | 0.856 | 0.906 | 0.808 | 4.44 | $0 · local |
| **qwen** (best local) | agentic view/note/submit | 39 | 0.933 | 0.927 | 0.947 | 1.06 | $0 · local |
| **claude** | Read only | 39 | **0.950** | **0.963** | **0.982** | **0.39** | **$10.47** |
| **claude code** | Read + Bash + Write + Edit | 39 | 0.933 | 0.962 | 0.968 | 0.49 | $13.50 |

**2.7× lower tensile error than the best local model** (0.39 vs qwen 1.06) and **13× lower than the
worst** (gemma 5.20), for about $0.81 per paper. On CF-P18 qwen **matches Claude exactly at 0.00 %**.

The residual gap is concentrated on swept curves rather than printed labels: CF-P11 **1.96 vs
6.45**, CF-P13 **1.78 vs 3.56**.

### It is reading, not tooling — established by ablation

The first Claude run made **220 Bash calls against 138 Reads**. Agents were rendering pages at
1100 dpi and detecting axis ticks programmatically, which would make this a chart-*digitisation*
result rather than a chart-*reading* one — a different and much weaker claim.

So the whole 13-paper set was re-run with code execution **forbidden**: Read tool only, no
rendering, no pixel arithmetic, no scripts. Compliance was verified against the agent transcripts
rather than trusted: **44 Read calls, zero Bash/Write/Edit across 39/39 agents.**

Read-only won on every metric and cost 22 % less. It was also better on CF-P24 — the paper where the
tool-enabled agents had digitised the axes (**0.54 vs 2.16**). The agents' own provenance explains
why it works at all: *"EVERY tensile_strength below is an EYEBALL ESTIMATE against the y-axis"* —
landing within 2 % on a paper where Gemma is 30 % out.

### Controls

- **Contamination.** Every extraction ran in a fresh subagent with no access to the session that
  built the ground truth, and was explicitly barred from opening any spreadsheet or looking for
  answers. Provenance strings cite page numbers and figure panels, not recalled values.

## 3. Supplementary information moves parameters and leaves outputs alone

CF-P13 states its process parameters **only in supplementary Table S1**; the main
article does not contain them. A/B over the same paper — main article (11 pp) vs main + SI merged
(21 pp) — 3 models × 3 repeats per arm, 18 runs:

![supplementary A/B](figures/fig3_supplementary_ab.png)

| metric | control | +SI | Mann-Whitney *p* | Cohen *d* |
|---|---|---|---|---|
| **parameter accuracy** (what SI supplies) | 0.393 | **0.916** | **0.0006** | **+2.70** |
| **UTS MAPE** (what SI does *not* supply) | 15.54 | 14.35 | 0.93 | −0.13 |

The dissociation is the result. The intervention moved exactly the metric it should and left the
other untouched — a stronger claim than "everything improved". It was pre-registered in the runner
script before the runs, on the reasoning that SI Table S1 carries parameters while tensile values
live in the main article's figures.

Per model, parameter accuracy control → +SI: gemma 0.191 → 0.754, mistral 0.613 → **0.993**,
qwen 0.376 → **1.000**. Qwen and Mistral reach the paper's answerability ceiling.

---

## 4. Accuracy costs time — and Gemma occupies the worst position

Mean wall-clock minutes per run:

| model | CF-P19 | CF-P11 | CF-P18 | mean | figure-locked UTS MAPE |
|---|---|---|---|---|---|
| mistral-small-3.1-24b | 3.6 | 3.7 | 2.3 | **3.2** | 18.78 % |
| gemma-3-27b-it | 5.3 | 3.9 | 4.1 | **4.4** | 40.78 % |
| qwen3-vl-32b-instruct | 9.9 | 7.8 | 4.5 | **7.4** | **3.48 %** |

![runtime vs accuracy](figures/fig5_runtime_vs_accuracy.png)

Qwen is **2.3× slower than Mistral** and the only model that reads charts reliably — a real and
quantified tradeoff, not a free win. Gemma is both slower than Mistral *and* less accurate than
either, because its fixed 256-token image encoder means additional compute cannot buy chart
resolution.

## 5. Row F1 and UTS accuracy rank models differently

![F1 vs UTS](figures/fig4_f1_vs_uts.png)

On CF-P18, Mistral identifies **every** row correctly (`row F1 = 1.000`) while getting the numbers
wrong (`UTS acc = 0.167`); Qwen reads every value exactly but returned one row too few on one of
three repeats. Reporting either metric alone inverts the ranking. Row F1 measures *did you find the
condition*; UTS accuracy measures *did you read the number*. They are different capabilities and
this benchmark separates them.

## 6. Prompt engineering helps the middle of the capability range

Full table and statistics in the [README](../README.md#prompt-engineering-ablation--naive-baseline).
The short version, from re-running all five configurations with an 869-character prompt against the
6,820-character engineered one:

- **gemma** — no significant gain on any metric. It cannot execute the rules.
- **mistral** — UTS MAPE 7.89 → 4.44 (*p* = 0.020).
- **qwen** — row F1 0.770 → 0.933 (*p* = 0.023), cell 0.853 → 0.927 (*p* = 0.014). Biggest gain.
- **claude** — cell accuracy only (*p* = 0.031); it avoids the corpus's traps unprompted.

And every **local** model invents more when engineered — false-fill up 5.2× / 3.7× / 3.6×, while
Claude's is unchanged. Coverage is bought with fabrication.

## 7. Failure modes worth naming

Catalogued in full, with the per-paper data behind each, in [failure-modes.md](failure-modes.md).

- **Value replication.** On CF-P11, one model emitted 52–57 rows covering the paper's full
  3-material × 3-sweep design (which is real — Figure 4 sweeps all three materials), but filled
  17–18 bare-PEEK rows with a single repeated value where the true values vary along the curve.
  Conditions right, numbers fabricated.
- **Sweep collapse.** On CF-P11, gemma and mistral emit `raster_angle = 0` for *every* row against
  the paper's 0–90° raster-angle sweep. They reproduce the parameter they expect rather than the one
  that varies.
- **Structurally valid, semantically empty.** One run returned 9 rows with every
  `tensile_strength` null — not caught by a zero-row check; a null-UTS row never matches in scoring.
