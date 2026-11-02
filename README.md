# PEEK-Bench beta v0.2: highlights

Vision-language models work through a paper with page views and notes, then submit one row per printed-and-tested
condition: 9 FFF process parameters and UTS. This snapshot covers every run up to 2026-10-26: 3,368 scored
Dev-13 runs in 61 arms of 29 models (26 open-weight models on a Mac mini or a 12 GB GPU,
3 Claude models through the API), plus dedicated sweeps on the six villain papers. The 10 test papers are held
out. Only metrics are published here; the ground truth and the papers are not.

The page has two separate sections. **Dev-13** scores all 13 development papers. **Villain-6** scores six of them, the
villain papers, on their own. The two are never pooled. Value-aware F1 is the headline metric in both. Figures and
fans show each section's 20 models with the highest value-aware F1; the CSVs list every arm.

## Dev-13: all 13 development papers

![Fan: value-aware F1, Dev-13, top 20 models](figures/fan_dev13_value_aware_f1_top20.svg)

Other Dev-13 fans: [row F1](figures/fan_dev13_row_f1_top20.svg) · [UTS MAPE](figures/fan_dev13_uts_mape_top20.svg) ·
[false-fill](figures/fan_dev13_false_fill_top20.svg)

### Findings

1. **A desktop model leads on value-aware F1.** Qwen3.8-27B reaches 95.7% value-aware F1 and 96.1 ± 0.6% row F1 on a Mac mini. New this round, Holo4-35B-A3B reaches 93.1% at 1.7 min per run (Fig. 1).
2. **Claude makes the fewest value errors and rarely fills blanks.** Its six agentic arms have UTS MAPE 0.33–1.13% and false-fill 0.0–3.7%; the five open-weight arms with the highest value-aware F1 fill 14–20% of blank cells. Ranking by value-aware F1 instead of row F1 moves Qwen3VL-30B-A3B from #2 to #15 and Claude Opus 5 (naive) from #12 to #5.
3. **The engineered prompt wins 18 of 24 pairs; at matched accuracy it helps every open-weight model and hurts every Claude model.** In the 88.5–91.5% band of two-prompt mean row F1, the 7 open-weight models gain +4.6 to +9.2 points and the 3 Claude models lose (−3.1 to −1.8). Value-aware F1 gives the same sign in 23 of 24 pairs. The link to accuracy is weak: Spearman ρ = −0.37 (p = 0.08) against the two-prompt mean F1. Against naive F1 it reads −0.66, but that is inflated because the difference contains the naive score (Fig. 2 shows the 16 pairs among the top 20 models).
4. **Six villain papers carry the differences.** The top 20 models average 98.7% row F1 on the other seven papers and 81.7% on the villain papers, where single scores range from 14 to 100% (Fig. 3). The Villain-6 section scores these papers on their own.
5. **Mixture-of-experts models are fast.** On the Mac they reach 92–94% row F1 at 1–5 min per run; the dense Qwen3.8-27B and Gemma4-31B need about 15. Holo4-35B-A3B runs 2.6× faster than its Qwen3.6-35B-A3B base and scores higher under both prompts (94.1 vs 91.7 engineered, 88.0 vs 84.6 naive) (Fig. 4).

### Figures

![Figure 1: Dev-13 leaderboard](figures/fig1_dev13_leaderboard.png)

![Figure 2: Dev-13 prompt effect](figures/fig2_dev13_prompt_effect.png)

![Figure 3: Dev-13 row F1 per paper](figures/fig3_dev13_per_paper.png)

![Figure 4: Dev-13 speed](figures/fig4_dev13_speed.png)

### Tables

**Top 15 arms by value-aware F1.** Row-F1 rank in brackets. Values are percentages except minutes per run, which
depend on the machine and are never pooled across machines.

| # | Arm | Value-aware F1 | Row F1 (rank) | UTS MAPE | False-fill | min/run (machine) |
|--:|---|--:|--:|--:|--:|--:|
| 1 | Qwen3.8-27B | 95.7 | 96.1 (1) | 0.53 | 15.2 | 14.9 (Mac) |
| 2 | Qwen3.6-35B-A3B Q8_0 | 93.2 | 93.9 (4) | 0.77 | 14.8 | 4.8 (Mac) |
| 3 | Holo4-35B-A3B | 93.1 | 94.1 (3) | 1.02 | 14.7 | 1.7 (Mac) |
| 4 | Claude Opus 5 API (v1 era) | 92.9 | 93.3 (7) | 0.49 | 7.4 | API |
| 5 | Claude Opus 5 · naive | 91.1 | 91.4 (12) | 0.46 | 1.2 | API |
| 6 | Gemma4-31B | 90.7 | 93.6 (6) | 1.77 | 19.7 | 15.2 (Mac) |
| 7 | Qwen3.6-35B-A3B | 90.7 | 91.7 (11) | 0.83 | 14.0 | 4.4 (Mac) |
| 8 | Claude Fable 5 · naive | 90.5 | 90.8 (14) | 0.40 | 3.7 | API |
| 9 | Claude Opus 4.8 · naive | 89.1 | 90.1 (15) | 1.13 | 0.0 | API |
| 10 | MiniCPM-V4.7-35B-A3B | 88.7 | 92.1 (10) | 1.66 | 3.7 | 1.2 (Mac) |
| 11 | Gemma4-26B-A4B | 87.9 | 92.6 (9) | 2.20 | 25.9 | 3.6 (Mac) |
| 12 | Claude Opus 4.8 | 87.9 | 88.3 (17) | 0.33 | 1.2 | API |
| 13 | Claude Fable 5 | 87.9 | 88.5 (16) | 0.49 | 3.7 | API |
| 14 | Claude Opus 5 | 87.8 | 88.3 (18) | 0.39 | 2.5 | API |
| 15 | Qwen3VL-30B-A3B | 87.1 | 94.4 (2) | 3.17 | 89.5 | 5.1 (Mac) |

**Engineered vs naive prompt, 24 models.** Differences are in row-F1 points, grouped by the two-prompt mean.

| Group | Pairs | Engineered wins | Median diff | Range |
|---|--:|--:|--:|---|
| Claude | 3 | 0 | −2.4 | −3.1 to −1.8 |
| Open-weight, mean F1 88.5–91.5% | 7 | 7 | +7.2 | +4.6 to +9.2 |
| Open-weight, mean F1 < 88.5% | 14 | 11 | +10.2 | −34.7 to +28.7 |
| **All** | **24** | **18** | **+7.2** | |

**New VLMs (Oct 24–26).** * marks an arm that lost whole papers to context-length failures (HTTP 400) and is not ranked.

| Model | Type | Value-aware F1 eng / naive | Row F1 eng | UTS MAPE eng | min/run eng (machine) | Base model (value-aware F1 eng) |
|---|---|--:|--:|--:|--:|---|
| Holo4-35B-A3B | MoE | 93.1 / 84.5 | 94.1 | 1.02 | 1.7 (Mac) | Qwen3.6-35B-A3B (90.7) |
| MiniCPM-V4.7-35B-A3B | MoE | 88.7 / 83.0 | 92.1 | 1.66 | 1.2 (Mac) | Qwen3.6-35B-A3B (90.7) |
| Sage-A1.5 | MoE | 75.4 / — | 76.4 | 0.81 | 7.7 (Mac) | Qwen3.6-35B-A3B (90.7) |
| Nemotron-3.5-Bolt-E4B | dense | 76.4* / 65.7 | 83.7* | 3.59* | 2.9 (Mac) | Gemma4-E4B (73.4) |
| InSight-doc-8B | dense | 80.3* / 58.5* | 80.6* | 0.25* | 2.1 (A2000) | Qwen3VL-8B (80.9) |
| lift-9B | dense | 58.7* / 58.9 | 61.2* | 1.87* | 1.1 (A2000) | Qwen3.5-9B (85.6) |

Full tables: [`dev13_leaderboard.csv`](tables/dev13_leaderboard.csv) (61 arms),
[`dev13_prompt_pairs.csv`](tables/dev13_prompt_pairs.csv), [`dev13_per_paper_f1.csv`](tables/dev13_per_paper_f1.csv).

---

## Villain-6: CF-P11, P13, P14, P18, P19 and P24

The six dev papers that separate the models. Every number in this section comes from these six papers alone:
six-paper subsets of the Dev-13 sweeps, pooled with dedicated six-paper sweeps where they exist. An arm is ranked only
with runs on all six.

![Fan: value-aware F1, Villain-6, top 20 models](figures/fan_villain6_value_aware_f1_top20.svg)

Other Villain-6 fan: [row F1](figures/fan_villain6_row_f1_top20.svg)

### Findings

1. **Qwen3.8-27B leads.** It reaches 90.3% value-aware F1 (91.1% row F1). The next three arms are Claude Opus 5 API (v1 era) at 89.5%, Qwen3.6-35B-A3B Q8_0 at 85.8% and Holo4-35B-A3B at 84.7% (Fig. 5).
2. **Claude keeps its values; two Qwen3-VL models lose 15–17 points to UTS errors.** The six Claude agentic arms stay within 2.2 points of their row F1 (UTS MAPE 0.79–2.72%). Qwen3VL-30B-A3B and Qwen3VL-32B lose 17.3 and 15.1 points (UTS MAPE 8.0 and 7.1%).
3. **The engineered prompt helps open-weight models and hurts Claude.** It wins 18 of 24 pairs on value-aware F1. The 4 strongest open-weight models gain +16.4 to +19.2 points; all 3 Claude models lose (−7.0 to −2.6).

### Figure

![Figure 5: Villain-6 leaderboard](figures/fig5_villain6_leaderboard.png)

### Table

**Top 15 arms by value-aware F1 on the six villain papers.** Row-F1 rank in brackets; values are percentages.

| # | Arm | Value-aware F1 | Row F1 (rank) | UTS MAPE | False-fill | Sweeps |
|--:|---|--:|--:|--:|--:|--:|
| 1 | Qwen3.8-27B | 90.3 | 91.1 (1) | 1.33 | 0.0 | 5 |
| 2 | Claude Opus 5 API (v1 era) | 89.5 | 90.5 (2) | 1.17 | 0.0 | 1 |
| 3 | Qwen3.6-35B-A3B Q8_0 | 85.8 | 87.4 (5) | 1.85 | 0.0 | 1 |
| 4 | Holo4-35B-A3B | 84.7 | 87.1 (6) | 2.44 | 0.0 | 1 |
| 5 | Qwen3.6-35B-A3B | 82.0 | 83.8 (11) | 1.82 | 2.2 | 5 |
| 6 | Claude Opus 5 · naive | 80.7 | 81.4 (13) | 1.11 | 0.0 | 3 |
| 7 | Gemma4-31B | 80.6 | 87.8 (4) | 4.51 | 0.0 | 3 |
| 8 | Claude Fable 5 · naive | 79.5 | 80.1 (16) | 0.95 | 0.0 | 3 |
| 9 | Claude Opus 4.8 · naive | 76.4 | 78.5 (18) | 2.72 | 0.0 | 3 |
| 10 | MiniCPM-V4.7-35B-A3B | 76.3 | 83.9 (10) | 3.99 | 0.0 | 1 |
| 11 | Claude Opus 4.8 | 73.7 | 74.6 (23) | 0.79 | 0.0 | 3 |
| 12 | Claude Fable 5 | 73.7 | 75.0 (22) | 1.17 | 0.0 | 3 |
| 13 | Claude Opus 5 | 73.6 | 74.6 (24) | 0.94 | 0.0 | 3 |
| 14 | Gemma4-26B-A4B | 73.6 | 84.2 (9) | 5.63 | 18.9 | 5 |
| 15 | Muse Glimmer 30B | 73.1 | 78.8 (17) | 4.74 | 0.0 | 3 |

Full tables: [`villain6_leaderboard.csv`](tables/villain6_leaderboard.csv) (62 arms),
[`villain6_prompt_pairs.csv`](tables/villain6_prompt_pairs.csv).

---

## Metrics

- **Value-aware F1** (headline): row F1 × mean UTS credit. Credit is 1 within 5% or 1 MPa and falls linearly to 0 at
  25% error.
- **Row F1:** ground-truth rows matched on the process parameters (Hungarian matching; UTS is not used for matching).
- **UTS MAPE:** mean absolute percentage error of UTS over the matched rows.
- **False-fill:** the share of cells the paper leaves blank that the model fills anyway.
- **Cell accuracy** (CSV only) accepts any parameter within 0.5 absolute units, which is loose for the millimetre
  columns. A 0.005 mm floor lowers it from 89.4% to
  88.8% (pooled, Oct-13 runs) and leaves the ranking almost unchanged.
- **Ranking:** Dev-13 ranks an arm only with runs on all 13 papers; Villain-6 only with runs on all six.
  - Not ranked in Dev-13: InSight-doc-8B engineered (10/13); Nemotron-3.5-Bolt-E4B engineered (12/13); lift-9B engineered (7/13); InSight-doc-8B naive (9/13); InternVL3.5-30B-A3B naive (10/13).
  - Not ranked in Villain-6: Nemotron-3.5-Bolt-E4B engineered (5/6); lift-9B engineered (4/6). Too few villain-paper runs to score: InSight-doc-8B engineered; InSight-doc-8B naive; InternVL3.5-30B-A3B naive.
  - Not included: Sage-A1.5 naive (unfinished) and Holo4-27B (not run).
