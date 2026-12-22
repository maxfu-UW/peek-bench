# What the metrics mean

They follow the extraction pipeline in order: **find the rows → align them to ground truth →
score the parameters → score the answer.**

## The four headline metrics

| metric | question it answers | tolerance |
|---|---|---|
| **row F1** | did the model find the right *conditions*? | match distance `< 0.5` |
| **cell acc** | of the parameter cells in matched rows, how many are right? | 1 % or ±0.5 absolute |
| **UTS acc** | fraction of tensile values correct | 5 % or ±1.0 MPa |
| **UTS MAPE** | mean absolute % error on tensile strength | — |

**Row alignment uses input parameters only — never the output.** Including UTS in the matching
distance lets the matcher pair rows that already agree on the answer and then score that answer as
correct.

**UTS gets a looser tolerance than parameters** because it is frequently read off a chart, while
parameters are usually tabulated.

**MAPE is the more informative metric**: accuracy is a step function that cannot distinguish missing
by 6 % from missing by 60 %. Which metric is least reliable depends on the model: on gemma-3-4b it
is UTS MAPE (CV 39.3 %), on gemma-3-12b it is recall (46.4 % swing), and on gemma-3-27b row F1 and
cell accuracy reproduce to three decimals. Three identical re-runs of the gemma-3-4b sweep put its
mean UTS MAPE at 40.85 / 17.47 / 36.36 (CV **39.3 %**) while cell accuracy moved 1.1 %. See
[capacity-curve.md](capacity-curve.md#metric-stability-measured).

## Row F1 and UTS accuracy measure different capabilities

They do not move together, and quoting one alone inverts rankings. Real examples from the dev-13
sweep:

| run | row F1 | UTS acc | what happened |
|---|---|---|---|
| CF-P11 mistral | **0.938** | **0.134** | found 94 % of conditions, read 13 % of values |
| CF-P01 mistral | 1.000 | 1.000 | tabulated paper — both agree |
| CF-P20 gemma | **0.000** | — | found every condition, reported `tensile_strength = null` on all |
| CF-P24 qwen | 0.667 | **0.967** | the inverse — read almost every value, mis-identified rows |

The CF-P20 gemma row is the important one. `0.000` does not mean "found nothing" — it means the model
identified the experiment and reported **no measurements**. A null-UTS row cannot match by design,
because the task's first inclusion criterion is *"has a reported UTS; no UTS ⇒ not a row"*.

Report **row F1 and UTS MAPE together**, always.

## Three diagnostics that qualify the headline numbers

**`false_fill_rate`** — of the cells ground truth leaves blank (the paper does not report them),
how often did the model invent a value? The curator's imputation defaults (0.4 mm, ±45, 100 %,
130 °C) are exactly what a model would guess, so this separates *reading* from
*convention-guessing*.

**`answerability_ceiling`** — fraction of ground-truth cells actually present in the source
document; cells absent from it are excluded from scoring. The ceiling lets a 0.75 be read as
"at ceiling".

**`alignment_degenerate` / `ambiguous_row_frac`** — whether GT rows can be told apart. Where a paper
varies only factors outside the schema (chamber or annealing temperature), per-row UTS is withheld and
an order-free **sorted MAPE** is reported instead; partial collisions are reported as a fraction.

## Reading a model row

```
gemma    F1 0.573   cell 0.798   MAPE 5.20
mistral  F1 0.856   cell 0.906   MAPE 4.44
```

Mistral is significantly better at **structure** (row F1 *p* = 0.043, cell *p* = 0.031) and
statistically **tied on values** (*p* = 0.38). Those are different capabilities. A single blended
"accuracy" score would report Mistral as broadly better, when what it actually does better is find
rows and write numbers down at all — it reads charts no better than Gemma does.

## Provenance

Every workbook carries `gt_file` and `gt_md5`, so any number can be traced to the exact ground
truth it was scored against. The scorer resolves the highest-versioned GT file rather than pinning
a name, because a stale ground truth fails as *plausible numbers* rather than as an error.
