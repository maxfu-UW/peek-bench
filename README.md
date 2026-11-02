# PEEK-Bench beta v0.2: highlights

Vision-language models work through a paper with page views and notes, then submit one row per printed-and-tested
condition: 9 FFF process parameters and UTS. This snapshot covers the 13 development papers of the CF-PEEK corpus
(the test split is held out) and every run up to 2026-10-26. That is 3,368 scored runs in 61 arms of
29 models: 26 open-weight models run on a Mac mini or a 12 GB GPU, and 3 Claude
models through the API. Only metrics are published here; the ground truth and the papers are not.

## Findings

1. **A desktop model finds the most rows.** Qwen3.8-27B reaches 96.1 ± 0.6% row F1 and 95.7% value-aware F1 on a Mac mini. New this round, Holo4-35B-A3B reaches 94.1% at 1.7 min per run (Fig. 1).
2. **Claude makes the fewest value errors and rarely fills blanks.** Its six agentic arms have UTS MAPE 0.33–1.13% and false-fill 0.0–3.7%. The five open-weight arms with the highest row F1 fill 15–89% of blank cells. Value-aware F1 also credits the values: Qwen3VL-30B-A3B drops from #2 to #15, and Claude Opus 5 (naive) rises from #12 to #5.
3. **The engineered prompt wins 18 of 24 pairs; at matched accuracy the sign follows the model family.** In the 88.5–91.5% band, all 7 open-weight models gain (+4.6 to +9.2 points) and all 3 Claude models lose (−3.1 to −1.8). The link to accuracy is weak: Spearman ρ = −0.37 (p = 0.08) against the two-prompt mean F1. Against naive F1 it reads −0.66, but that is inflated because the difference contains the naive score (Fig. 2).
4. **Six hard papers carry the differences.** The 15 strongest models average 99.0% row F1 on the other seven papers and 80.8% on the hard six, where single scores range from 14 to 100% (Fig. 3).
5. **Mixture-of-experts models are fast.** On the Mac they reach 92–94% row F1 at 1–5 min per run; the dense Qwen3.8-27B and Gemma4-31B need about 15. Holo4-35B-A3B runs 2.6× faster than its Qwen3.6-35B-A3B base and scores higher under both prompts (94.1 vs 91.7 engineered, 88.0 vs 84.6 naive) (Fig. 4).

## Figures

![Figure 1: leaderboard](figures/fig1_leaderboard.png)

![Figure 2: prompt effect](figures/fig2_prompt_effect.png)

![Figure 3: per-paper row F1](figures/fig3_per_paper.png)

![Figure 4: speed](figures/fig4_speed.png)

## Fans

The fan figures from the main branch, redrawn for this snapshot: one blade per ranked arm, sorted best to worst.

![Fan: row F1 on the 13 dev papers](figures/fan_row_f1.svg)

The other fans: [value-aware F1](figures/fan_value_aware_f1.svg) · [UTS MAPE](figures/fan_uts_mape.svg) ·
[false-fill](figures/fan_false_fill.svg) · [row F1 on the six hard papers](figures/fan_hard6_row_f1.svg)

## Tables

**Top 15 arms by row F1.** Value-aware F1 rank in brackets. Values are percentages except minutes per run, which
depend on the machine and are never pooled across machines.

| # | Arm | Row F1 | Value-aware F1 (rank) | UTS MAPE | False-fill | min/run (machine) |
|--:|---|--:|--:|--:|--:|--:|
| 1 | Qwen3.8-27B | 96.1 | 95.7 (1) | 0.53 | 15.2 | 14.9 (Mac) |
| 2 | Qwen3VL-30B-A3B | 94.4 | 87.1 (15) | 3.17 | 89.5 | 5.1 (Mac) |
| 3 | Holo4-35B-A3B | 94.1 | 93.1 (3) | 1.02 | 14.7 | 1.7 (Mac) |
| 4 | Qwen3.6-35B-A3B Q8_0 | 93.9 | 93.2 (2) | 0.77 | 14.8 | 4.8 (Mac) |
| 5 | Qwen3VL-32B | 93.8 | 86.9 (16) | 2.92 | 54.9 | 8.3 (Mac) |
| 6 | Gemma4-31B | 93.6 | 90.7 (6) | 1.77 | 19.7 | 15.2 (Mac) |
| 7 | Claude Opus 5 API (v1 era) | 93.3 | 92.9 (4) | 0.49 | 7.4 | API |
| 8 | Gemma4-12B (CUDA) | 92.6 | 83.3 (21) | 4.09 | 33.8 | 23.4 (A2000) |
| 9 | Gemma4-26B-A4B | 92.6 | 87.9 (11) | 2.20 | 25.9 | 3.6 (Mac) |
| 10 | MiniCPM-V4.7-35B-A3B | 92.1 | 88.7 (10) | 1.66 | 3.7 | 1.2 (Mac) |
| 11 | Qwen3.6-35B-A3B | 91.7 | 90.7 (7) | 0.83 | 14.0 | 4.4 (Mac) |
| 12 | Claude Opus 5 · naive | 91.4 | 91.1 (5) | 0.46 | 1.2 | API |
| 13 | Gemma4-12B QAT | 90.9 | 86.0 (17) | 2.28 | 35.9 | 14.8 (A2000) |
| 14 | Claude Fable 5 · naive | 90.8 | 90.5 (8) | 0.40 | 3.7 | API |
| 15 | Claude Opus 4.8 · naive | 90.1 | 89.1 (9) | 1.13 | 0.0 | API |

**Engineered vs naive prompt, 24 models.** Differences are in row-F1 points, grouped by the two-prompt mean.

| Group | Pairs | Engineered wins | Median diff | Range |
|---|--:|--:|--:|---|
| Claude | 3 | 0 | −2.4 | −3.1 to −1.8 |
| Open-weight, mean F1 88.5–91.5% | 7 | 7 | +7.2 | +4.6 to +9.2 |
| Open-weight, mean F1 < 88.5% | 14 | 11 | +10.2 | −34.7 to +28.7 |
| **All** | **24** | **18** | **+7.2** | |

**New VLMs (Oct 24–26).** * marks an arm that lost whole papers to context-length failures (HTTP 400) and is not ranked.

| Model | Class | Row F1 eng / naive | Value-aware F1 eng | UTS MAPE eng | min/run eng (machine) | Base model, eng F1 |
|---|---|--:|--:|--:|--:|---|
| Holo4-35B-A3B | MoE | 94.1 / 88.0 | 93.1 | 1.02 | 1.7 (Mac) | Qwen3.6-35B-A3B, 91.7 |
| MiniCPM-V4.7-35B-A3B | MoE | 92.1 / 87.6 | 88.7 | 1.66 | 1.2 (Mac) | Qwen3.6-35B-A3B, 91.7 |
| Sage-A1.5 | MoE | 76.4 / — | 75.4 | 0.81 | 7.7 (Mac) | Qwen3.6-35B-A3B, 91.7 |
| Nemotron-3.5-Bolt-E4B | dense | 83.7* / 67.8 | 76.4* | 3.59* | 2.9 (Mac) | Gemma4-E4B, 82.0 |
| InSight-doc-8B | dense | 80.6* / 59.1* | 80.3* | 0.25* | 2.1 (A2000) | Qwen3VL-8B, 86.6 |
| lift-9B | dense | 61.2* / 63.8 | 58.7* | 1.87* | 1.1 (A2000) | Qwen3.5-9B, 87.1 |

Full tables: [`tables/leaderboard.csv`](tables/leaderboard.csv) (61 arms),
[`tables/prompt_pairs.csv`](tables/prompt_pairs.csv), [`tables/per_paper_f1.csv`](tables/per_paper_f1.csv).

## Metrics

- **Row F1:** ground-truth rows matched on the process parameters (Hungarian matching; UTS is not used for matching).
- **Value-aware F1:** row F1 × mean UTS credit. Credit is 1 within 5% or 1 MPa and falls linearly to 0 at 25% error.
- **UTS MAPE:** mean absolute percentage error of UTS over the matched rows.
- **False-fill:** the share of cells the paper leaves blank that the model fills anyway.
- **Cell accuracy** (CSV only) accepts any parameter within 0.5 absolute units, which is loose for the millimetre
  columns. A 0.005 mm floor lowers it from 89.4% to
  88.8% (pooled, Oct-13 runs) and leaves the ranking almost unchanged.
- **Ranking:** an arm is ranked only if it has runs on all 13 papers. Not ranked: Nemotron-3.5-Bolt-E4B engineered (12/13); InSight-doc-8B engineered (10/13); lift-9B engineered (7/13); InSight-doc-8B naive (9/13); InternVL3.5-30B-A3B naive (10/13). Not included: Sage-A1.5
  naive (unfinished) and Holo4-27B (not run).
