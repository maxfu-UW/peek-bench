# PEEK-Bench beta v0.6

<img src="figures/overview_workflow_va_fan_top30.svg" width="100%" alt="PEEK-Bench overview: value-aware F1 on Dev-13 for the top 30 arms, and the benchmark workflow">

Vision-language models work through a paper with page views and notes, then submit one row per printed-and-tested
condition: 9 FFF process parameters and UTS. This snapshot covers runs up to 2026-10-26, the Claude Opus 5.5 runs of
2026-11-03, the Claude Haiku 5.5 runs of 2026-11-06, three local arms completed on 2026-11-10/11 (Holo4-27B under both prompts, Sage-A1.5
naive), the Claude Fable 5.2 runs of 2026-11-17 and the Claude Opus 5.6 and Sonnet 5.6 runs of 2026-12-21:
3,602 scored Dev-13 runs in 67 arms of 32 models (27 open-weight
models on a Mac mini or a 12 GB GPU, 5 Claude models through the API), plus
dedicated sweeps on the six villain papers. The 10 test papers are held out. Only metrics are published here; the ground
truth and the papers are not.

The Claude results are Claude Opus 5.6, Claude Opus 5.5, Claude Sonnet 5.6, Claude Fable 5.2 and Claude Haiku 5.5, each under the naive prompt and under the same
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

1. **A desktop model and Claude tie at the top.** Qwen3.8-27B reaches 95.73% value-aware F1 and 96.08% row F1 on a Mac mini; Claude Opus 5.6 under the engineered prompt reaches 95.73% and 96.05%. Claude Opus 5.5, Claude Sonnet 5.6 and Claude Fable 5.2 reach 95.72%; all five tie at 95.7%. Claude Haiku 5.5 follows at 95.6%. Among the VLMs added since Oct 24, Holo4-35B-A3B reaches 93.1% at 1.7 min per run (Fig. 1).
2. **Claude makes the fewest value errors and rarely fills blanks.** Its 10 arms (Claude Opus 5.6, Claude Opus 5.5, Claude Sonnet 5.6, Claude Fable 5.2 and Claude Haiku 5.5, both prompts) have UTS MAPE 0.37–0.43% and false-fill 1.2–3.7%; the five open-weight arms with the highest value-aware F1 fill 14–20% of blank cells. Ranking by value-aware F1 instead of row F1 moves Qwen3VL-30B-A3B from #8 to #19.
3. **The engineered prompt wins 24 of 28 pairs, Claude included.** Open-weight models gain a median +8.5 points of row F1; Claude Opus 5.6 +5.2; Claude Sonnet 5.6 +4.7; Claude Haiku 5.5 +4.4; Claude Fable 5.2 +3.8; Claude Opus 5.5 +3.7. Only the engineered prompt carries the scope notes of CF-P11 and CF-P18. Without those two papers the open-weight median is +3.4 (18 of 23 pairs still favour the engineered prompt), while the Claude gains are smaller (Claude Opus 5.6 +1.6; Claude Sonnet 5.6 +1.1; Claude Haiku 5.5 +0.5; Claude Fable 5.2 0.0; Claude Opus 5.5 −0.1). Value-aware F1 gives the same sign in 27 of 28 pairs. The link to accuracy is weak: Spearman ρ = −0.37 (p = 0.05) against the two-prompt mean F1 (Fig. 2 shows the 17 pairs among the models in the top 30 arms).
4. **Six villain papers carry the differences.** The top 30 arms average 99.2% row F1 on the other seven papers and 82.7% on the villain papers, where single scores range from 15 to 100% (Fig. 3). The Villain-6 section scores these papers on their own.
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
| 1 | Qwen3.8-27B | 95.73 | 96.08 (1) | 0.53 | 15.2 | 14.9 (Mac) |
| 2 | Claude Opus 5.6 | 95.73 | 96.05 (2) | 0.393 | 3.7 | API |
| 3 | Claude Opus 5.5 | 95.72 | 96.05 (2) | 0.398 | 3.7 | API |
| 4 | Claude Sonnet 5.6 | 95.72 | 96.05 (2) | 0.386 | 3.7 | API |
| 5 | Claude Fable 5.2 | 95.72 | 96.05 (2) | 0.394 | 3.7 | API |
| 6 | Claude Haiku 5.5 | 95.6 | 95.9 (6) | 0.386 | 3.7 | API |
| 7 | Qwen3.6-35B-A3B Q8_0 | 93.7 | 94.42 (7) | 0.77 | 14.8 | 4.8 (Mac) |
| 8 | Holo4-35B-A3B | 93.1 | 94.1 (10) | 1.019 | 14.7 | 1.7 (Mac) |
| 9 | Claude Opus 5.5 · naive | 92.0 | 92.34 (15) | 0.404 | 3.7 | API |
| 10 | Claude Fable 5.2 · naive | 91.9 | 92.26 (16) | 0.397 | 3.7 | API |
| 11 | Gemma4-31B | 91.3 | 94.2 (9) | 1.77 | 19.7 | 15.2 (Mac) |
| 12 | Claude Haiku 5.5 · naive | 91.2 | 91.6 (18) | 0.43 | 1.2 | API |
| 13 | Qwen3.6-35B-A3B | 91.10 | 92.1 (17) | 0.83 | 14.0 | 4.4 (Mac) |
| 14 | Claude Sonnet 5.6 · naive | 91.09 | 91.3 (20) | 0.391 | 3.7 | API |
| 15 | Holo4-27B | 90.9 | 91.5 (19) | 0.69 | 10.3 | 10.8 (Mac) |
| 16 | Claude Opus 5.6 · naive | 90.7 | 90.9 (22) | 0.37 | 3.7 | API |
| 17 | MiniCPM-V4.7-35B-A3B | 89.5 | 93.0 (14) | 1.66 | 3.7 | 1.2 (Mac) |
| 18 | Gemma4-26B-A4B | 88.6 | 93.3 (12) | 2.20 | 25.9 | 3.6 (Mac) |
| 19 | Qwen3VL-30B-A3B | 87.1 | 94.40 (8) | 3.17 | 89.5 | 5.1 (Mac) |
| 20 | Qwen3VL-32B | 87.0 | 93.9 (11) | 2.92 | 54.9 | 8.3 (Mac) |
| 21 | Gemma4-12B QAT | 86.3 | 91.2 (21) | 2.28 | 35.9 | 14.8 (A2000) |
| 22 | Qwen3.5-9B | 85.7 | 87.2 (28) | 1.016 | 38.5 | 9.2 (A2000) |
| 23 | Qwen3.8-27B · naive | 85.3 | 86.9 (29) | 1.018 | 16.0 | 11.5 (Mac) |
| 24 | Holo4-35B-A3B · naive | 84.5 | 88.0 (23) | 2.62 | 26.0 | 0.8 (Mac) |
| 25 | Gemma4-12B (CUDA) | 83.7 | 93.1 (13) | 4.09 | 33.8 | 23.4 (A2000) |
| 26 | MiniCPM-V4.7-35B-A3B · naive | 83.2 | 87.8 (25) | 3.15 | 30.9 | 0.8 (Mac) |
| 27 | Gemma4-12B QAT · naive | 82.8 | 85.4 (34) | 3.24 | 23.5 | 9.1 (A2000) |
| 28 | Gemma4-31B · naive | 82.3 | 84.7 (35) | 2.03 | 25.6 | 11.9 (Mac) |
| 29 | Qwen3.6-35B-A3B · naive | 82.0 | 84.55 (37) | 2.86 | 9.9 | 2.2 (Mac) |
| 30 | Muse Glimmer 30B | 81.8 | 84.57 (36) | 2.23 | 21.0 | 8.5 (Mac) |

**Engineered vs naive prompt, 28 models.** Differences are in row-F1 points, grouped by the two-prompt mean. The
last column leaves out CF-P11 and CF-P18, the two papers with a scope note in the engineered prompt.

| Group | Pairs | Engineered wins | Median diff | Range | Median diff without CF-P11, CF-P18 |
|---|--:|--:|--:|---|--:|
| Claude | 5 | 5 | +4.4 | +3.7 to +5.2 | +0.5 |
| Open-weight, mean F1 ≥ 90% | 4 | 4 | +6.5 | +5.2 to +9.2 | +2.7 |
| Open-weight, mean F1 80–90% | 9 | 8 | +8.5 | −2.0 to +21.6 | +4.8 |
| Open-weight, mean F1 < 80% | 10 | 7 | +14.1 | −34.7 to +28.7 | +5.0 |
| **All** | **28** | **24** | **+7.0** | | **+2.2** |

**New VLMs (Oct 24 – Nov 11).** * marks an arm that is not ranked.

| Model | Type | Value-aware F1 eng / naive | Row F1 eng | UTS MAPE eng | min/run eng (machine) | Base model (value-aware F1 eng) |
|---|---|--:|--:|--:|--:|---|
| Holo4-35B-A3B | MoE | 93.1 / 84.5 | 94.1 | 1.02 | 1.7 (Mac) | Qwen3.6-35B-A3B (91.10) |
| Holo4-27B | dense | 90.9 / 69.1 | 91.5 | 0.69 | 10.8 (Mac) | Qwen3.8-27B (95.73) |
| MiniCPM-V4.7-35B-A3B | MoE | 89.5 / 83.2 | 93.0 | 1.66 | 1.2 (Mac) | Qwen3.6-35B-A3B (91.10) |
| Sage-A1.5 | MoE | 75.4 / 77.6 | 76.4 | 0.81 | 7.7 (Mac) | Qwen3.6-35B-A3B (91.10) |
| Nemotron-3.5-Bolt-E4B | dense | 76.4* / 65.7 | 83.7* | 3.59* | 2.9 (Mac) | Gemma4-E4B (73.5) |
| InSight-doc-8B | dense | 80.3* / 58.5* | 80.6* | 0.25* | 2.1 (A2000) | Qwen3VL-8B (80.9) |
| lift-9B | dense | 58.7* / 59.0 | 61.2* | 1.87* | 1.1 (A2000) | Qwen3.5-9B (85.7) |

Full tables: [`dev13_leaderboard.csv`](tables/dev13_leaderboard.csv) (67 arms),
[`dev13_prompt_pairs.csv`](tables/dev13_prompt_pairs.csv), [`dev13_per_paper_f1.csv`](tables/dev13_per_paper_f1.csv).

---

## Villain-6: CF-P11, P13, P14, P18, P19 and P24

The six dev papers that separate the models. Every number in this section comes from these six papers alone:
six-paper subsets of the Dev-13 sweeps, pooled with dedicated six-paper sweeps where they exist. An arm is ranked only
with runs on all six.

![Fan: value-aware F1, Villain-6, top 30 arms](figures/fan_villain6_value_aware_f1_top30.svg)

Other Villain-6 fan: [row F1](figures/fan_villain6_row_f1_top30.svg)

### Findings

1. **Claude Opus 5.6, Claude Opus 5.5, Claude Sonnet 5.6, Claude Fable 5.2 and Claude Haiku 5.5 tie at the top.** They reach 90.73–90.74% value-aware F1 (91.5% row F1). The next three arms are Qwen3.8-27B at 90.3%, Qwen3.6-35B-A3B Q8_0 at 86.8% and Holo4-27B at 85.9% (Fig. 5).
2. **Claude keeps its values; two Qwen3-VL models lose 15–17 points to UTS errors.** The 10 Claude arms stay within 0.8 points of their row F1 (UTS MAPE 0.88–1.03%). Qwen3VL-30B-A3B and Qwen3VL-32B lose 17.3 and 15.1 points (UTS MAPE 8.0 and 7.1%).
3. **The engineered prompt wins 24 of 28 pairs on value-aware F1.** The 4 strongest open-weight models gain +16.4 to +30.5 points; Claude Opus 5.6 +10.8; Claude Sonnet 5.6 +10.0; Claude Haiku 5.5 +9.8; Claude Fable 5.2 +8.2; Claude Opus 5.5 +8.1. Both scope-note papers are villain papers: on the other four, Claude Opus 5.6 reads +4.0; Claude Sonnet 5.6 reads +2.8; Claude Haiku 5.5 reads +1.7; Claude Fable 5.2 reads 0.0; Claude Opus 5.5 reads −0.2.

### Figure

![Figure 5: Villain-6 leaderboard](figures/fig5_villain6_leaderboard.png)

### Table

**Top 30 arms by value-aware F1 on the six villain papers.** Row-F1 rank in brackets; benchmark scores are in
percentages (%).

| # | Arm | Value-aware F1 | Row F1 (rank) | UTS MAPE | False-fill | Runs per paper |
|--:|---|--:|--:|--:|--:|--:|
| 1 | Claude Opus 5.6 | 90.74 | 91.5 (1) | 0.942 | 0.0 | 3 |
| 2 | Claude Opus 5.5 | 90.74 | 91.5 (1) | 0.955 | 0.0 | 3 |
| 3 | Claude Sonnet 5.6 | 90.74 | 91.5 (1) | 0.925 | 0.0 | 3 |
| 4 | Claude Fable 5.2 | 90.74 | 91.5 (1) | 0.945 | 0.0 | 3 |
| 5 | Claude Haiku 5.5 | 90.73 | 91.5 (1) | 0.927 | 0.0 | 3 |
| 6 | Qwen3.8-27B | 90.3 | 91.1 (6) | 1.33 | 0.0 | 14 |
| 7 | Qwen3.6-35B-A3B Q8_0 | 86.8 | 88.50 (7) | 1.85 | 0.0 | 3 |
| 8 | Holo4-27B | 85.9 | 87.12 (11) | 1.61 | 0.0 | 3 |
| 9 | Holo4-35B-A3B | 84.7 | 87.11 (12) | 2.44 | 0.0 | 2.7 |
| 10 | Qwen3.6-35B-A3B | 83.0 | 84.9 (16) | 1.82 | 2.2 | 15 |
| 11 | Claude Opus 5.5 · naive | 82.7 | 83.4 (17) | 0.97 | 0.0 | 3 |
| 12 | Claude Fable 5.2 · naive | 82.5 | 83.2 (18) | 0.953 | 0.0 | 3 |
| 13 | Gemma4-31B | 81.3 | 88.47 (8) | 4.51 | 0.0 | 8.7 |
| 14 | Claude Haiku 5.5 · naive | 80.9 | 81.7 (20) | 1.03 | 0.0 | 3 |
| 15 | Claude Sonnet 5.6 · naive | 80.7 | 81.3 (21) | 0.937 | 0.0 | 3 |
| 16 | Claude Opus 5.6 · naive | 79.9 | 80.3 (24) | 0.88 | 0.0 | 3 |
| 17 | MiniCPM-V4.7-35B-A3B | 78.2 | 85.8 (13) | 3.99 | 0.0 | 3 |
| 18 | Gemma4-26B-A4B | 75.0 | 85.6 (14) | 5.63 | 18.9 | 15 |
| 19 | Muse Glimmer 30B | 73.7 | 79.4 (25) | 4.74 | 0.0 | 9 |
| 20 | Qwen3VL-32B | 72.1 | 87.2 (10) | 7.06 | 55.7 | 14.7 |
| 21 | Qwen3.8-27B · naive | 71.24 | 73.0 (33) | 1.79 | 0.0 | 9 |
| 22 | Qwen3VL-30B-A3B | 71.18 | 88.45 (9) | 8.03 | 89.3 | 13.2 |
| 23 | Gemma4-12B QAT | 70.3 | 80.9 (23) | 5.69 | 63.7 | 9 |
| 24 | Qwen3VL-32B · naive | 68.4 | 77.4 (26) | 5.19 | 18.8 | 3 |
| 25 | Holo4-35B-A3B · naive | 68.3 | 76.4 (27) | 6.25 | 35.7 | 2.7 |
| 26 | Gemma4-12B (CUDA) | 65.6 | 85.4 (15) | 9.54 | 55.6 | 3 |
| 27 | Qwen3.5-9B | 65.5 | 68.1 (37) | 2.25 | 48.4 | 15 |
| 28 | MiniCPM-V4.7-35B-A3B · naive | 64.5 | 74.5 (30) | 7.57 | 33.3 | 3 |
| 29 | Gemma4-12B QAT · naive | 62.80 | 68.4 (35) | 7.76 | 33.3 | 3 |
| 30 | Qwen3.6-35B-A3B · naive | 62.79 | 68.3 (36) | 6.86 | 14.8 | 9 |

Full tables: [`villain6_leaderboard.csv`](tables/villain6_leaderboard.csv) (68 arms),
[`villain6_prompt_pairs.csv`](tables/villain6_prompt_pairs.csv).

---

## Metrics

- **Value-aware F1** (headline): row F1 × mean UTS credit. Credit is 1 within 5% or 1 MPa and falls linearly to 0 at
  25% error.
- **Row F1:** ground-truth rows matched on the process parameters (Hungarian matching; UTS is not used for matching).
- **UTS MAPE:** mean absolute percentage error of UTS over the matched rows.
- **False-fill:** the share of cells the paper leaves blank that the model fills anyway.

*Commit date and time: 2026-12-22 09:48 PST.*
