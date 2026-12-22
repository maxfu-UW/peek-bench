# PEEK-Bench

A benchmark for LLM extraction of process–property data from **figure-heavy** additive-manufacturing
papers. The task: given a PDF of an FFF/FDM carbon-fibre/PEEK study, emit one row per
printed-and-tested condition with **nine process parameters** and the **ultimate tensile strength (UTS)**.

The interesting part is not the text. It is that **a large share of the target values exist only
inside raster figures** — bar labels, swept curves, axis ticks — so the benchmark measures whether a
model can *read a chart*, not whether it can summarise prose (text-only).

---

## Why this benchmark exists

This benchmark's authors have built a dataset like this by hand before: a manually curated
process–property dataset of **pure (unreinforced) PEEK** studies, assembled for a machine-learning
meta-analysis of polymer additive manufacturing (Fu & Zobeiry, 2026). Curating it — reading each
paper, locating every printed-and-tested condition, transcribing values that often exist only inside
figures — took **months of expert time**. PEEK-Bench applies the same curation discipline to a new
**carbon-fibre PEEK** corpus and asks, with a scored instrument, whether an LLM can absorb that
labour. **The two datasets are distinct: the 2026 journal paper's pure-PEEK data is *not* the ground truth
used here.**

> Fu, H., & Zobeiry, N. (2026). Data-driven machine learning meta-analysis of process–property
> relationships in polymer additive manufacturing. *Journal of Manufacturing Processes, 163*,
> 100–113. https://doi.org/10.1016/j.jmapro.2026.02.044
>
> 

![Workflow of the pure-PEEK meta-analysis: hand-curated data collection and visualization, neural-network training and ranking, and Sobol sensitivity analysis](docs/figures/fu2026_workflow.svg)

*The workflow behind that predecessor study (figure from Fu & Zobeiry, 2026). Its left column —
collecting studies and hand-curating the raw data — is the months-of-expert-time stage PEEK-Bench
measures the automation of; every downstream stage is only as good as that input.*

---

## PEEK-Bench beta v0.4

<img src="figures/overview_workflow_va_fan_top30.svg" width="100%" alt="PEEK-Bench overview: value-aware F1 on Dev-13 for the top 30 arms, and the benchmark workflow">

Vision-language models work through a paper with page views and notes, then submit one row per printed-and-tested
condition: 9 FFF process parameters and UTS. This snapshot covers runs up to 2026-10-26, the Claude runs of
2026-11-03 and three local arms completed on 2026-11-10/11 (Holo4-27B under both prompts, Sage-A1.5 naive):
3,368 scored Dev-13 runs in 61 arms of 29 models (27 open-weight
models on a Mac mini or a 12 GB GPU, 2 Claude models through the API), plus
dedicated sweeps on the six villain papers. The 10 test papers are held out. Only metrics are published here; the ground
truth and the papers are not.

The Claude results are Claude Fable 5.1 and Claude Opus 5.5, each under the naive prompt and under the same
engineered prompt as the local models, run as Claude Code agents that read the page images.

The page has two separate sections. **Dev-13** scores all 13 development papers. **Villain-6** scores six of them, the
villain papers, on their own. The two are never pooled. Value-aware F1 is the headline metric in both. Fans and
tables show each section's 30 arms (one model under one prompt) with the highest value-aware F1; Figs. 1–5 show
the models among them; the CSVs list every arm.

### Dev-13: all 13 development papers

![Fan: UTS MAPE, Dev-13, top 30 arms](figures/fan_dev13_uts_mape_top30.svg)

Other Dev-13 fans: [value-aware F1](figures/fan_dev13_value_aware_f1_top30.svg) · [row F1](figures/fan_dev13_row_f1_top30.svg) ·
[false-fill](figures/fan_dev13_false_fill_top30.svg)

#### Findings

1. **A desktop model and Claude tie at the top.** Qwen3.8-27B reaches 95.7% value-aware F1 and 96.1% row F1 on a Mac mini; Claude Fable 5.1 under the engineered prompt reaches 95.7% and 96.1%. Claude Opus 5.5 is less than a point behind, at 95.3%. Among the VLMs added since Oct 24, Holo4-35B-A3B reaches 93.1% at 1.7 min per run (Fig. 1).
2. **Claude makes the fewest value errors and rarely fills blanks.** Its 4 arms (Claude Fable 5.1 and Claude Opus 5.5, both prompts) have UTS MAPE 0.40–0.41% and false-fill 3.7%; the five open-weight arms with the highest value-aware F1 fill 14–20% of blank cells. Ranking by value-aware F1 instead of row F1 moves Qwen3VL-30B-A3B from #4 to #13.
3. **The engineered prompt wins 21 of 25 pairs, Claude included.** Open-weight models gain a median +8.5 points of row F1; Claude Fable 5.1 +3.8; Claude Opus 5.5 +3.7. Only the engineered prompt carries the scope notes of CF-P11 and CF-P18. Without those two papers the open-weight median is +3.7 (17 of 23 pairs still favour the engineered prompt), while for Claude the two prompts are level (Claude Fable 5.1 0.0; Claude Opus 5.5 −0.1). Value-aware F1 gives the same sign in 24 of 25 pairs. The link to accuracy is weak: Spearman ρ = −0.32 (p = 0.12) against the two-prompt mean F1 (Fig. 2 shows the 17 pairs among the models in the top 30 arms).
4. **Six villain papers carry the differences.** The top 30 arms average 98.6% row F1 on the other seven papers and 79.0% on the villain papers, where single scores range from 14 to 100% (Fig. 3). The Villain-6 section scores these papers on their own.
5. **Mixture-of-experts models are fast.** On the Mac they reach 92–94% row F1 at 1–5 min per run; the dense Qwen3.8-27B, Gemma4-31B, Holo4-27B and Muse Glimmer 30B need 8–15. Holo4-35B-A3B runs 2.6× faster than its Qwen3.6-35B-A3B base and scores higher under both prompts (94.1 vs 91.7 engineered, 88.0 vs 84.6 naive) (Fig. 4).

#### Figures

![Figure 1: Dev-13 leaderboard](figures/fig1_dev13_leaderboard.png)

![Figure 2: Dev-13 prompt effect](figures/fig2_dev13_prompt_effect.png)

![Figure 3: Dev-13 row F1 per paper](figures/fig3_dev13_per_paper.png)

![Figure 4: Dev-13 speed](figures/fig4_dev13_speed.png)

![Figure 6: Dev-13 naive prompt, row F1 vs value-aware F1](figures/fig6_dev13_naive_rowf1_vs_va.png)

![Figure 7: Dev-13 value-aware F1 per arm, Tillicum H200 cluster with random seed 42 vs Mac mini / Nvidia RTX A2000 GPU (12GB VRAM)](figures/fig7_dev13_tillicum_seed42_vs_mac.png)

#### Tables

**Top 30 arms by value-aware F1.** Row-F1 rank in brackets. Values are percentages except minutes per run, which
depend on the machine and are never pooled across machines.

| # | Arm | Value-aware F1 | Row F1 (rank) | UTS MAPE | False-fill | min/run (machine) |
|--:|---|--:|--:|--:|--:|--:|
| 1 | Qwen3.8-27B | 95.7 | 96.1 (1) | 0.53 | 15.2 | 14.9 (Mac) |
| 2 | Claude Fable 5.1 | 95.7 | 96.1 (2) | 0.40 | 3.7 | API |
| 3 | Claude Opus 5.5 | 95.3 | 95.6 (3) | 0.40 | 3.7 | API |
| 4 | Qwen3.6-35B-A3B Q8_0 | 93.2 | 93.9 (6) | 0.77 | 14.8 | 4.8 (Mac) |
| 5 | Holo4-35B-A3B | 93.1 | 94.1 (5) | 1.02 | 14.7 | 1.7 (Mac) |
| 6 | Claude Fable 5.1 · naive | 91.9 | 92.2 (11) | 0.41 | 3.7 | API |
| 7 | Claude Opus 5.5 · naive | 91.6 | 91.9 (13) | 0.40 | 3.7 | API |
| 8 | Gemma4-31B | 90.7 | 93.6 (8) | 1.77 | 19.7 | 15.2 (Mac) |
| 9 | Qwen3.6-35B-A3B | 90.7 | 91.7 (14) | 0.83 | 14.0 | 4.4 (Mac) |
| 10 | Holo4-27B | 90.4 | 91.0 (15) | 0.69 | 10.3 | 10.8 (Mac) |
| 11 | MiniCPM-V4.7-35B-A3B | 88.7 | 92.1 (12) | 1.66 | 3.7 | 1.2 (Mac) |
| 12 | Gemma4-26B-A4B | 87.9 | 92.6 (10) | 2.20 | 25.9 | 3.6 (Mac) |
| 13 | Qwen3VL-30B-A3B | 87.1 | 94.4 (4) | 3.17 | 89.5 | 5.1 (Mac) |
| 14 | Qwen3VL-32B | 86.9 | 93.8 (7) | 2.92 | 54.9 | 8.3 (Mac) |
| 15 | Gemma4-12B QAT | 86.0 | 90.9 (16) | 2.28 | 35.9 | 14.8 (A2000) |
| 16 | Qwen3.5-9B | 85.6 | 87.1 (22) | 1.02 | 38.5 | 9.2 (A2000) |
| 17 | Qwen3.8-27B · naive | 85.3 | 86.9 (23) | 1.02 | 16.0 | 11.5 (Mac) |
| 18 | Holo4-35B-A3B · naive | 84.5 | 88.0 (17) | 2.62 | 26.0 | 0.8 (Mac) |
| 19 | Gemma4-12B (CUDA) | 83.3 | 92.6 (9) | 4.09 | 33.8 | 23.4 (A2000) |
| 20 | MiniCPM-V4.7-35B-A3B · naive | 83.0 | 87.6 (20) | 3.15 | 30.9 | 0.8 (Mac) |
| 21 | Gemma4-12B QAT · naive | 82.7 | 85.2 (28) | 3.24 | 23.5 | 9.1 (A2000) |
| 22 | Gemma4-31B · naive | 82.3 | 84.7 (29) | 2.03 | 25.6 | 11.9 (Mac) |
| 23 | Qwen3.6-35B-A3B · naive | 82.0 | 84.6 (30) | 2.86 | 9.9 | 2.2 (Mac) |
| 24 | Muse Glimmer 30B | 81.5 | 84.3 (31) | 2.23 | 21.0 | 8.5 (Mac) |
| 25 | Qwen3VL-32B · naive | 81.2 | 85.3 (27) | 2.18 | 22.4 | 10.5 (Mac) |
| 26 | Gemma4-26B-A4B · naive | 81.2 | 86.2 (25) | 3.57 | 12.3 | 3.0 (Mac) |
| 27 | Gemma4-12B (Metal) | 80.9 | 87.9 (18) | 3.50 | 36.0 | 12.5 (Mac) |
| 28 | Qwen3VL-8B | 80.9 | 86.6 (24) | 3.51 | 73.0 | 3.5 (A2000) |
| 29 | GLM-4.6V-Flash | 78.2 | 83.9 (32) | 3.50 | 28.3 | 3.5 (A2000) |
| 30 | Agents-A1-35B · naive | 77.9 | 79.2 (35) | 1.07 | 29.2 | 4.4 (Mac) |

**Engineered vs naive prompt, 25 models.** Differences are in row-F1 points, grouped by the two-prompt mean. The
last column leaves out CF-P11 and CF-P18, the two papers with a scope note in the engineered prompt.

| Group | Pairs | Engineered wins | Median diff | Range | Median diff without CF-P11, CF-P18 |
|---|--:|--:|--:|---|--:|
| Claude | 2 | 2 | +3.8 | +3.7 to +3.8 | 0.0 |
| Open-weight, mean F1 ≥ 90% | 3 | 3 | +7.2 | +6.1 to +9.2 | +3.7 |
| Open-weight, mean F1 80–90% | 10 | 9 | +7.8 | −2.1 to +21.0 | +2.9 |
| Open-weight, mean F1 < 80% | 10 | 7 | +14.1 | −34.7 to +28.7 | +4.9 |
| **All** | **25** | **21** | **+7.2** | | **+3.2** |

**New VLMs (Oct 24 – Nov 11).** * marks an arm that is not ranked.

| Model | Type | Value-aware F1 eng / naive | Row F1 eng | UTS MAPE eng | min/run eng (machine) | Base model (value-aware F1 eng) |
|---|---|--:|--:|--:|--:|---|
| Holo4-35B-A3B | MoE | 93.1 / 84.5 | 94.1 | 1.02 | 1.7 (Mac) | Qwen3.6-35B-A3B (90.7) |
| Holo4-27B | dense | 90.4 / 69.1 | 91.0 | 0.69 | 10.8 (Mac) | Qwen3.8-27B (95.7) |
| MiniCPM-V4.7-35B-A3B | MoE | 88.7 / 83.0 | 92.1 | 1.66 | 1.2 (Mac) | Qwen3.6-35B-A3B (90.7) |
| Sage-A1.5 | MoE | 75.4 / 77.5 | 76.4 | 0.81 | 7.7 (Mac) | Qwen3.6-35B-A3B (90.7) |
| Nemotron-3.5-Bolt-E4B | dense | 76.4* / 65.7 | 83.7* | 3.59* | 2.9 (Mac) | Gemma4-E4B (73.4) |
| InSight-doc-8B | dense | 80.3* / 58.5* | 80.6* | 0.25* | 2.1 (A2000) | Qwen3VL-8B (80.9) |
| lift-9B | dense | 58.7* / 58.9 | 61.2* | 1.87* | 1.1 (A2000) | Qwen3.5-9B (85.6) |

Full tables: [`dev13_leaderboard.csv`](tables/dev13_leaderboard.csv) (61 arms),
[`dev13_prompt_pairs.csv`](tables/dev13_prompt_pairs.csv), [`dev13_per_paper_f1.csv`](tables/dev13_per_paper_f1.csv).

---

### Villain-6: CF-P11, P13, P14, P18, P19 and P24

The six dev papers that separate the models. Every number in this section comes from these six papers alone:
six-paper subsets of the Dev-13 sweeps, pooled with dedicated six-paper sweeps where they exist. An arm is ranked only
with runs on all six.

![Fan: value-aware F1, Villain-6, top 30 arms](figures/fan_villain6_value_aware_f1_top30.svg)

Other Villain-6 fan: [row F1](figures/fan_villain6_row_f1_top30.svg)

#### Findings

1. **Claude Fable 5.1 and Qwen3.8-27B tie at the top.** They reach 90.7% and 90.3% value-aware F1 (91.5% and 91.1% row F1). The next arms are Claude Opus 5.5 at 89.8%, Qwen3.6-35B-A3B Q8_0 at 85.8%, then Holo4-27B and Holo4-35B-A3B, tied at 84.7% (Fig. 5).
2. **Claude keeps its values; two Qwen3-VL models lose 15–17 points to UTS errors.** The 4 Claude arms stay within 0.7 points of their row F1 (UTS MAPE 0.95–0.97%). Qwen3VL-30B-A3B and Qwen3VL-32B lose 17.3 and 15.1 points (UTS MAPE 8.0 and 7.1%).
3. **The engineered prompt wins 21 of 25 pairs on value-aware F1.** The 4 strongest open-weight models gain +16.4 to +29.4 points; Claude Fable 5.1 +8.3; Claude Opus 5.5 +8.1. Both scope-note papers are villain papers: on the other four, Claude Fable 5.1 reads 0.0; Claude Opus 5.5 reads −0.2.

#### Figure

![Figure 5: Villain-6 leaderboard](figures/fig5_villain6_leaderboard.png)

#### Table

**Top 30 arms by value-aware F1 on the six villain papers.** Row-F1 rank in brackets; benchmark scores are in
percentages (%).

| # | Arm | Value-aware F1 | Row F1 (rank) | UTS MAPE | False-fill | Runs per paper |
|--:|---|--:|--:|--:|--:|--:|
| 1 | Claude Fable 5.1 | 90.7 | 91.5 (1) | 0.95 | 0.0 | 3 |
| 2 | Qwen3.8-27B | 90.3 | 91.1 (2) | 1.33 | 0.0 | 14 |
| 3 | Claude Opus 5.5 | 89.8 | 90.5 (3) | 0.95 | 0.0 | 3 |
| 4 | Qwen3.6-35B-A3B Q8_0 | 85.8 | 87.4 (6) | 1.85 | 0.0 | 3 |
| 5 | Holo4-27B | 84.7 | 86.0 (9) | 1.61 | 0.0 | 3 |
| 6 | Holo4-35B-A3B | 84.7 | 87.1 (7) | 2.44 | 0.0 | 2.7 |
| 7 | Claude Fable 5.1 · naive | 82.4 | 83.2 (14) | 0.97 | 0.0 | 3 |
| 8 | Qwen3.6-35B-A3B | 82.0 | 83.8 (13) | 1.82 | 2.2 | 15 |
| 9 | Claude Opus 5.5 · naive | 81.7 | 82.4 (15) | 0.97 | 0.0 | 3 |
| 10 | Gemma4-31B | 80.6 | 87.8 (5) | 4.51 | 0.0 | 8.7 |
| 11 | MiniCPM-V4.7-35B-A3B | 76.3 | 83.9 (12) | 3.99 | 0.0 | 3 |
| 12 | Gemma4-26B-A4B | 73.6 | 84.2 (11) | 5.63 | 18.9 | 15 |
| 13 | Muse Glimmer 30B | 73.1 | 78.8 (19) | 4.74 | 0.0 | 9 |
| 14 | Qwen3VL-32B | 71.9 | 86.9 (8) | 7.06 | 55.7 | 14.7 |
| 15 | Qwen3.8-27B · naive | 71.2 | 73.0 (27) | 1.79 | 0.0 | 9 |
| 16 | Qwen3VL-30B-A3B | 71.1 | 88.4 (4) | 8.03 | 89.3 | 13.2 |
| 17 | Gemma4-12B QAT | 69.7 | 80.2 (18) | 5.69 | 63.7 | 9 |
| 18 | Holo4-35B-A3B · naive | 68.3 | 76.4 (21) | 6.25 | 35.7 | 2.7 |
| 19 | Qwen3VL-32B · naive | 68.2 | 77.1 (20) | 5.19 | 18.8 | 3 |
| 20 | Qwen3.5-9B | 65.4 | 68.0 (31) | 2.25 | 48.4 | 15 |
| 21 | Gemma4-12B (CUDA) | 64.6 | 84.2 (10) | 9.54 | 55.6 | 3 |
| 22 | MiniCPM-V4.7-35B-A3B · naive | 64.0 | 74.0 (25) | 7.57 | 33.3 | 3 |
| 23 | Qwen3.6-35B-A3B · naive | 62.8 | 68.3 (29) | 6.86 | 14.8 | 9 |
| 24 | Gemma4-12B QAT · naive | 62.4 | 68.0 (30) | 7.76 | 33.3 | 3 |
| 25 | Qwen3VL-8B | 61.8 | 75.1 (22) | 8.95 | 46.7 | 7 |
| 26 | Gemma4-31B · naive | 61.6 | 67.0 (33) | 5.08 | 0.0 | 3 |
| 27 | Gemma4-26B-A4B · naive | 59.2 | 70.2 (28) | 8.58 | 22.2 | 3 |
| 28 | Gemma4-12B (Metal) | 58.7 | 73.8 (26) | 9.15 | 57.1 | 3 |
| 29 | Ministral-3-8B · naive (six-paper sweeps) | 56.9 | 80.8 (17) | 13.31 | 2.5 | 8.8 |
| 30 | Muse Glimmer 30B · naive | 56.1 | 59.5 (35) | 3.90 | 0.0 | 3 |

Full tables: [`villain6_leaderboard.csv`](tables/villain6_leaderboard.csv) (62 arms),
[`villain6_prompt_pairs.csv`](tables/villain6_prompt_pairs.csv).

---

### Metrics

- **Value-aware F1** (headline): row F1 × mean UTS credit. Credit is 1 within 5% or 1 MPa and falls linearly to 0 at
  25% error.
- **Row F1:** ground-truth rows matched on the process parameters (Hungarian matching; UTS is not used for matching).
- **UTS MAPE:** mean absolute percentage error of UTS over the matched rows.
- **False-fill:** the share of cells the paper leaves blank that the model fills anyway.

<sub>For reproducibility, a random seed of 42 is recommended for every VLM (llama-server `--seed 42`). The authors tested several seeds (none, 42, 43 and 44) and observed only small changes in the benchmark scores.</sub>

---

## License

PEEK-Bench is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) (Creative Commons Attribution
4.0 International); the full text is in [LICENSE](LICENSE).

*Commit date and time: 2026-12-21 18:23 PST.*
