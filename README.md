# PEEK-Bench beta v0.5

<img src="figures/overview_workflow_va_fan_top30.svg" width="100%" alt="PEEK-Bench overview: value-aware F1 on Dev-13 for the top 30 arms, and the benchmark workflow">

Vision-language models work through a paper with page views and notes, then submit one row per printed-and-tested
condition: 9 FFF process parameters and UTS. This snapshot covers runs up to 2026-10-26, the Claude Opus 5.5 runs of
2026-11-03, three local arms completed on 2026-11-10/11 (Holo4-27B under both prompts, Sage-A1.5
naive) and the Claude Fable 5.2 runs of 2026-11-17:
3,368 scored Dev-13 runs in 61 arms of 29 models (27 open-weight
models on a Mac mini or a 12 GB GPU, 2 Claude models through the API), plus
dedicated sweeps on the six villain papers. The 10 test papers are held out. Only metrics are published here; the ground
truth and the papers are not.

The Claude results are Claude Opus 5.5 and Claude Fable 5.2, each under the naive prompt and under the same
engineered prompt as the local models, run as Claude Code agents that read the page images.

The page has two separate sections. **Dev-13** scores all 13 development papers. **Villain-6** scores six of them, the
villain papers, on their own. The two are never pooled. Value-aware F1 is the headline metric in both. Fans and
tables show each section's 30 arms (one model under one prompt) with the highest value-aware F1; Figs. 1–5 show
the models among them; the CSVs list every arm.

## Dev-13: all 13 development papers

![Fan: UTS MAPE, Dev-13, top 30 arms](figures/fan_dev13_uts_mape_top30.svg)

Other Dev-13 fans: [value-aware F1](figures/fan_dev13_value_aware_f1_top30.svg) · [row F1](figures/fan_dev13_row_f1_top30.svg) ·
[false-fill](figures/fan_dev13_false_fill_top30.svg)

### Findings

1. **A desktop model and Claude tie at the top.** Qwen3.8-27B reaches 95.7% value-aware F1 and 96.1% row F1 on a Mac mini; Claude Opus 5.5 under the engineered prompt reaches 95.7% and 96.1%. Claude Fable 5.2 ties them at 95.7%. Among the VLMs added since Oct 24, Holo4-35B-A3B reaches 93.1% at 1.7 min per run (Fig. 1).
2. **Claude makes the fewest value errors and rarely fills blanks.** Its 4 arms (Claude Opus 5.5 and Claude Fable 5.2, both prompts) have UTS MAPE 0.39–0.40% and false-fill 3.7%; the five open-weight arms with the highest value-aware F1 fill 14–20% of blank cells. Ranking by value-aware F1 instead of row F1 moves Qwen3VL-30B-A3B from #5 to #13.
3. **The engineered prompt wins 21 of 25 pairs, Claude included.** Open-weight models gain a median +8.5 points of row F1; Claude Fable 5.2 +3.8; Claude Opus 5.5 +3.7. Only the engineered prompt carries the scope notes of CF-P11 and CF-P18. Without those two papers the open-weight median is +3.4 (18 of 23 pairs still favour the engineered prompt), while for Claude the two prompts are level (Claude Fable 5.2 0.0; Claude Opus 5.5 −0.1). Value-aware F1 gives the same sign in 24 of 25 pairs. The link to accuracy is weak: Spearman ρ = −0.33 (p = 0.10) against the two-prompt mean F1 (Fig. 2 shows the 17 pairs among the models in the top 30 arms).
4. **Six villain papers carry the differences.** The top 30 arms average 98.6% row F1 on the other seven papers and 79.4% on the villain papers, where single scores range from 15 to 100% (Fig. 3). The Villain-6 section scores these papers on their own.
5. **Mixture-of-experts models are fast.** On the Mac they reach 92–94% row F1 at 1–5 min per run; the dense Qwen3.8-27B, Gemma4-31B, Holo4-27B and Muse Glimmer 30B need 8–15. Holo4-35B-A3B runs 2.6× faster than its Qwen3.6-35B-A3B base and scores higher under both prompts (94.1 vs 92.1 engineered, 88.0 vs 84.6 naive) (Fig. 4).

### Figures

![Figure 1: Dev-13 leaderboard](figures/fig1_dev13_leaderboard.png)

![Figure 2: Dev-13 prompt effect](figures/fig2_dev13_prompt_effect.png)

![Figure 3: Dev-13 row F1 per paper](figures/fig3_dev13_per_paper.png)

![Figure 4: Dev-13 speed](figures/fig4_dev13_speed.png)

![Figure 6: Dev-13 naive prompt, row F1 vs value-aware F1](figures/fig6_dev13_naive_rowf1_vs_va.png)

### Tables

**Top 30 arms by value-aware F1.** Row-F1 rank in brackets. Values are percentages except minutes per run, which
depend on the machine and are never pooled across machines.

| # | Arm | Value-aware F1 | Row F1 (rank) | UTS MAPE | False-fill | min/run (machine) |
|--:|---|--:|--:|--:|--:|--:|
| 1 | Qwen3.8-27B | 95.7 | 96.1 (1) | 0.53 | 15.2 | 14.9 (Mac) |
| 2 | Claude Opus 5.5 | 95.7 | 96.1 (2) | 0.40 | 3.7 | API |
| 3 | Claude Fable 5.2 | 95.7 | 96.1 (2) | 0.39 | 3.7 | API |
| 4 | Qwen3.6-35B-A3B Q8_0 | 93.7 | 94.4 (4) | 0.77 | 14.8 | 4.8 (Mac) |
| 5 | Holo4-35B-A3B | 93.1 | 94.1 (7) | 1.02 | 14.7 | 1.7 (Mac) |
| 6 | Claude Opus 5.5 · naive | 92.0 | 92.3 (12) | 0.40 | 3.7 | API |
| 7 | Claude Fable 5.2 · naive | 91.9 | 92.3 (13) | 0.40 | 3.7 | API |
| 8 | Gemma4-31B | 91.3 | 94.2 (6) | 1.77 | 19.7 | 15.2 (Mac) |
| 9 | Qwen3.6-35B-A3B | 91.1 | 92.1 (14) | 0.83 | 14.0 | 4.4 (Mac) |
| 10 | Holo4-27B | 90.9 | 91.5 (15) | 0.69 | 10.3 | 10.8 (Mac) |
| 11 | MiniCPM-V4.7-35B-A3B | 89.5 | 93.0 (11) | 1.66 | 3.7 | 1.2 (Mac) |
| 12 | Gemma4-26B-A4B | 88.6 | 93.3 (9) | 2.20 | 25.9 | 3.6 (Mac) |
| 13 | Qwen3VL-30B-A3B | 87.1 | 94.4 (5) | 3.17 | 89.5 | 5.1 (Mac) |
| 14 | Qwen3VL-32B | 87.0 | 93.9 (8) | 2.92 | 54.9 | 8.3 (Mac) |
| 15 | Gemma4-12B QAT | 86.3 | 91.2 (16) | 2.28 | 35.9 | 14.8 (A2000) |
| 16 | Qwen3.5-9B | 85.7 | 87.2 (22) | 1.02 | 38.5 | 9.2 (A2000) |
| 17 | Qwen3.8-27B · naive | 85.3 | 86.9 (23) | 1.02 | 16.0 | 11.5 (Mac) |
| 18 | Holo4-35B-A3B · naive | 84.5 | 88.0 (17) | 2.62 | 26.0 | 0.8 (Mac) |
| 19 | Gemma4-12B (CUDA) | 83.7 | 93.1 (10) | 4.09 | 33.8 | 23.4 (A2000) |
| 20 | MiniCPM-V4.7-35B-A3B · naive | 83.2 | 87.8 (19) | 3.15 | 30.9 | 0.8 (Mac) |
| 21 | Gemma4-12B QAT · naive | 82.8 | 85.4 (28) | 3.24 | 23.5 | 9.1 (A2000) |
| 22 | Gemma4-31B · naive | 82.3 | 84.7 (29) | 2.03 | 25.6 | 11.9 (Mac) |
| 23 | Qwen3.6-35B-A3B · naive | 82.0 | 84.6 (31) | 2.86 | 9.9 | 2.2 (Mac) |
| 24 | Muse Glimmer 30B | 81.8 | 84.6 (30) | 2.23 | 21.0 | 8.5 (Mac) |
| 25 | Qwen3VL-32B · naive | 81.3 | 85.4 (27) | 2.18 | 22.4 | 10.5 (Mac) |
| 26 | Gemma4-26B-A4B · naive | 81.2 | 86.2 (25) | 3.57 | 12.3 | 3.0 (Mac) |
| 27 | Gemma4-12B (Metal) | 81.0 | 88.0 (18) | 3.50 | 36.0 | 12.5 (Mac) |
| 28 | Qwen3VL-8B | 80.9 | 86.6 (24) | 3.51 | 73.0 | 3.5 (A2000) |
| 29 | GLM-4.6V-Flash | 78.2 | 83.9 (32) | 3.50 | 28.3 | 3.5 (A2000) |
| 30 | Agents-A1-35B · naive | 77.9 | 79.2 (35) | 1.07 | 29.2 | 4.4 (Mac) |

**Engineered vs naive prompt, 25 models.** Differences are in row-F1 points, grouped by the two-prompt mean. The
last column leaves out CF-P11 and CF-P18, the two papers with a scope note in the engineered prompt.

| Group | Pairs | Engineered wins | Median diff | Range | Median diff without CF-P11, CF-P18 |
|---|--:|--:|--:|---|--:|
| Claude | 2 | 2 | +3.8 | +3.7 to +3.8 | 0.0 |
| Open-weight, mean F1 ≥ 90% | 4 | 4 | +6.5 | +5.2 to +9.2 | +2.7 |
| Open-weight, mean F1 80–90% | 9 | 8 | +8.5 | −2.0 to +21.6 | +4.8 |
| Open-weight, mean F1 < 80% | 10 | 7 | +14.1 | −34.7 to +28.7 | +5.0 |
| **All** | **25** | **21** | **+7.6** | | **+3.2** |

**New VLMs (Oct 24 – Nov 11).** * marks an arm that is not ranked.

| Model | Type | Value-aware F1 eng / naive | Row F1 eng | UTS MAPE eng | min/run eng (machine) | Base model (value-aware F1 eng) |
|---|---|--:|--:|--:|--:|---|
| Holo4-35B-A3B | MoE | 93.1 / 84.5 | 94.1 | 1.02 | 1.7 (Mac) | Qwen3.6-35B-A3B (91.1) |
| Holo4-27B | dense | 90.9 / 69.1 | 91.5 | 0.69 | 10.8 (Mac) | Qwen3.8-27B (95.7) |
| MiniCPM-V4.7-35B-A3B | MoE | 89.5 / 83.2 | 93.0 | 1.66 | 1.2 (Mac) | Qwen3.6-35B-A3B (91.1) |
| Sage-A1.5 | MoE | 75.4 / 77.6 | 76.4 | 0.81 | 7.7 (Mac) | Qwen3.6-35B-A3B (91.1) |
| Nemotron-3.5-Bolt-E4B | dense | 76.4* / 65.7 | 83.7* | 3.59* | 2.9 (Mac) | Gemma4-E4B (73.5) |
| InSight-doc-8B | dense | 80.3* / 58.5* | 80.6* | 0.25* | 2.1 (A2000) | Qwen3VL-8B (80.9) |
| lift-9B | dense | 58.7* / 59.0 | 61.2* | 1.87* | 1.1 (A2000) | Qwen3.5-9B (85.7) |

Full tables: [`dev13_leaderboard.csv`](tables/dev13_leaderboard.csv) (61 arms),
[`dev13_prompt_pairs.csv`](tables/dev13_prompt_pairs.csv), [`dev13_per_paper_f1.csv`](tables/dev13_per_paper_f1.csv).

---

## Villain-6: CF-P11, P13, P14, P18, P19 and P24

The six dev papers that separate the models. Every number in this section comes from these six papers alone:
six-paper subsets of the Dev-13 sweeps, pooled with dedicated six-paper sweeps where they exist. An arm is ranked only
with runs on all six.

![Fan: value-aware F1, Villain-6, top 30 arms](figures/fan_villain6_value_aware_f1_top30.svg)

Other Villain-6 fan: [row F1](figures/fan_villain6_row_f1_top30.svg)

### Findings

1. **Claude Opus 5.5 and Claude Fable 5.2 tie at the top.** They reach 90.7% and 90.7% value-aware F1 (91.5% and 91.5% row F1). The next three arms are Qwen3.8-27B at 90.3%, Qwen3.6-35B-A3B Q8_0 at 86.8% and Holo4-27B at 85.9% (Fig. 5).
2. **Claude keeps its values; two Qwen3-VL models lose 15–17 points to UTS errors.** The 4 Claude arms stay within 0.7 points of their row F1 (UTS MAPE 0.95–0.97%). Qwen3VL-30B-A3B and Qwen3VL-32B lose 17.3 and 15.1 points (UTS MAPE 8.0 and 7.1%).
3. **The engineered prompt wins 21 of 25 pairs on value-aware F1.** The 4 strongest open-weight models gain +16.4 to +30.5 points; Claude Fable 5.2 +8.2; Claude Opus 5.5 +8.1. Both scope-note papers are villain papers: on the other four, Claude Fable 5.2 reads 0.0; Claude Opus 5.5 reads −0.2.

### Figure

![Figure 5: Villain-6 leaderboard](figures/fig5_villain6_leaderboard.png)

### Table

**Top 30 arms by value-aware F1 on the six villain papers.** Row-F1 rank in brackets; benchmark scores are in
percentages (%).

| # | Arm | Value-aware F1 | Row F1 (rank) | UTS MAPE | False-fill | Runs per paper |
|--:|---|--:|--:|--:|--:|--:|
| 1 | Claude Opus 5.5 | 90.7 | 91.5 (1) | 0.95 | 0.0 | 3 |
| 2 | Claude Fable 5.2 | 90.7 | 91.5 (1) | 0.95 | 0.0 | 3 |
| 3 | Qwen3.8-27B | 90.3 | 91.1 (3) | 1.33 | 0.0 | 14 |
| 4 | Qwen3.6-35B-A3B Q8_0 | 86.8 | 88.5 (4) | 1.85 | 0.0 | 3 |
| 5 | Holo4-27B | 85.9 | 87.1 (8) | 1.61 | 0.0 | 3 |
| 6 | Holo4-35B-A3B | 84.7 | 87.1 (9) | 2.44 | 0.0 | 2.7 |
| 7 | Qwen3.6-35B-A3B | 83.0 | 84.9 (13) | 1.82 | 2.2 | 15 |
| 8 | Claude Opus 5.5 · naive | 82.7 | 83.4 (14) | 0.97 | 0.0 | 3 |
| 9 | Claude Fable 5.2 · naive | 82.5 | 83.2 (15) | 0.95 | 0.0 | 3 |
| 10 | Gemma4-31B | 81.3 | 88.5 (5) | 4.51 | 0.0 | 8.7 |
| 11 | MiniCPM-V4.7-35B-A3B | 78.2 | 85.8 (10) | 3.99 | 0.0 | 3 |
| 12 | Gemma4-26B-A4B | 75.0 | 85.6 (11) | 5.63 | 18.9 | 15 |
| 13 | Muse Glimmer 30B | 73.7 | 79.4 (19) | 4.74 | 0.0 | 9 |
| 14 | Qwen3VL-32B | 72.1 | 87.2 (7) | 7.06 | 55.7 | 14.7 |
| 15 | Qwen3.8-27B · naive | 71.2 | 73.0 (27) | 1.79 | 0.0 | 9 |
| 16 | Qwen3VL-30B-A3B | 71.2 | 88.5 (6) | 8.03 | 89.3 | 13.2 |
| 17 | Gemma4-12B QAT | 70.3 | 80.9 (18) | 5.69 | 63.7 | 9 |
| 18 | Qwen3VL-32B · naive | 68.4 | 77.4 (20) | 5.19 | 18.8 | 3 |
| 19 | Holo4-35B-A3B · naive | 68.3 | 76.4 (21) | 6.25 | 35.7 | 2.7 |
| 20 | Gemma4-12B (CUDA) | 65.6 | 85.4 (12) | 9.54 | 55.6 | 3 |
| 21 | Qwen3.5-9B | 65.5 | 68.1 (31) | 2.25 | 48.4 | 15 |
| 22 | MiniCPM-V4.7-35B-A3B · naive | 64.5 | 74.5 (24) | 7.57 | 33.3 | 3 |
| 23 | Gemma4-12B QAT · naive | 62.8 | 68.4 (29) | 7.76 | 33.3 | 3 |
| 24 | Qwen3.6-35B-A3B · naive | 62.8 | 68.3 (30) | 6.86 | 14.8 | 9 |
| 25 | Qwen3VL-8B | 61.8 | 75.1 (22) | 8.95 | 46.7 | 7 |
| 26 | Gemma4-31B · naive | 61.6 | 67.0 (33) | 5.08 | 0.0 | 3 |
| 27 | Gemma4-26B-A4B · naive | 59.2 | 70.2 (28) | 8.58 | 22.2 | 3 |
| 28 | Gemma4-12B (Metal) | 58.9 | 74.0 (26) | 9.15 | 57.1 | 3 |
| 29 | Ministral-3-8B · naive (six-paper sweeps) | 57.0 | 81.0 (17) | 13.31 | 2.5 | 8.8 |
| 30 | Muse Glimmer 30B · naive | 56.1 | 59.5 (35) | 3.90 | 0.0 | 3 |

Full tables: [`villain6_leaderboard.csv`](tables/villain6_leaderboard.csv) (62 arms),
[`villain6_prompt_pairs.csv`](tables/villain6_prompt_pairs.csv).

---

## Metrics

- **Value-aware F1** (headline): row F1 × mean UTS credit. Credit is 1 within 5% or 1 MPa and falls linearly to 0 at
  25% error.
- **Row F1:** ground-truth rows matched on the process parameters (Hungarian matching; UTS is not used for matching).
- **UTS MAPE:** mean absolute percentage error of UTS over the matched rows.
- **False-fill:** the share of cells the paper leaves blank that the model fills anyway.

*Commit date and time: 2026-12-20 23:35 PST.*
