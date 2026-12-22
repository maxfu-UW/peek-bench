# The capacity curve, and what repeating whole sweeps revealed

Gemma 3 spends a **fixed visual budget at every model size**: 258 tokens per page, independent of
parameter count. Measured separately on 4B, 12B and 27B with a token-delta probe (identical prompt
with and without the image, compare `prompt_tokens`), not taken from documentation. That makes
Gemma 3 the only family in the roster where **parameters vary with perception held constant**.

All arms: engineered prompt, ctx 40,960, temperature 0.1, 13 dev papers × 3 repeats = 39 runs per
sweep, one Mac Mini M4 Pro, `lmstudio-community` GGUF at Q4_K_M.

**Every arm has now been swept at least twice.** Values below are means across whole sweeps, ± the
standard deviation *between* sweeps.

| model | sweeps | row F1 | recall | precision | cell acc | UTS MAPE |
|---|---|---|---|---|---|---|
| **4B** | 3 | 0.371 ± 0.046 | 0.336 ± 0.032 | 0.655 ± 0.069 | 0.746 ± 0.008 | **31.56 ± 12.41** |
| **12B** | 2 | 0.362 ± 0.105 | 0.371 ± 0.122 | 0.404 ± 0.082 | 0.805 ± 0.028 | **9.54 ± 1.23** |
| **27B** | 2 | 0.572 ± 0.001 | 0.645 ± 0.045 | 0.609 ± 0.046 | 0.798 ± 0.000 | **5.51 ± 0.44** |

## What is monotone

**UTS MAPE: 31.56 → 9.54 → 5.51.** **Recall: 0.336 → 0.371 → 0.645.** Both order with parameters,
and both survive repetition.

**Row F1 does not: 0.371 → 0.362 → 0.572.** The 4B and 12B are tied within their error bars.

## Reproducibility scales with model size

Repeating whole sweeps was intended to put error bars on the curve. It measured something the
campaign had not looked for.

| model | worst relative swing between identical sweeps | on |
|---|---|---|
| **4B** | **74.1 %** | UTS MAPE |
| **12B** | **46.4 %** | recall |
| **27B** | **11.4 %** | UTS MAPE |

**Small models are not merely less accurate — they are less reproducible.** A single sweep of the
27B is a usable estimate of that arm; a single sweep of the 4B is close to a draw from a wide
distribution. Nothing changed between sweeps but temperature-0.1 sampling.

**F1 can hide the instability that produced it.** Between the 27B's two sweeps, recall fell 9.5 %
and precision rose 11.4 % while row F1 moved **0.573 → 0.571**. Reporting F1 alone would have
shown a perfectly stable arm and concealed that it had traded coverage for correctness.

## Metric stability, measured

From three identical 4B sweeps:

| metric | run 1 | run 2 | run 3 | CV |
|---|---|---|---|---|
| cell accuracy | 0.745 | 0.754 | 0.738 | **1.1 %** |
| recall | 0.321 | 0.314 | 0.373 | 9.6 % |
| precision | 0.619 | 0.611 | 0.735 | 10.6 % |
| row F1 | 0.336 | 0.354 | 0.423 | 12.4 % |
| **UTS MAPE** | **40.85** | **17.47** | **36.36** | **39.3 %** |

On the 4B, UTS MAPE is the least stable metric measured. It is averaged per paper before averaging
across papers; between two identical sweeps CF-P18 (2 GT rows) swung **218.65 → 37.91**.

**Metric stability is itself model-dependent**: on the 12B the least stable metric was **recall**,
and on the 27B row F1 and cell accuracy were reproducible to three decimal places.

## Cost

| arm | sweeps | wall clock |
|---|---|---|
| 4B | 3 | 29 m + 45 m + 29 m |
| 12B | 2 | 2 h 48 m + 2 h 36 m |
| 27B | 2 | 3 h 24 m + 3 h 05 m |

All on one M4 Pro, $0 compute. The 4B is ~6× faster per sweep than the 27B, which is why three
repeats were affordable there first — and why the instability was discoverable at all.
