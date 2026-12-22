# Prompts

The two system prompts of PEEK-Bench, verbatim as sent to the models.

- [`naive_prompt.txt`](naive_prompt.txt): the naive prompt (869 characters).
- [`engineered_prompt.txt`](engineered_prompt.txt): the engineered prompt with its field schema filled in (6,820 characters), as sent for every paper except CF-P11 and CF-P18.

For CF-P11 and CF-P18 the engineered prompt also carries a paper-specific scope note, inserted after the inclusion criteria under the heading `PAPER-SPECIFIC SCOPE (overrides nothing above; narrows what counts for THIS paper):`. The two notes, verbatim:

**CF-P11**

```text
MATERIAL RESTRICTION: extract ONLY rows whose material is 2% SCF/PEEK (fiber_weight_fraction = 2). Every row you emit for this paper must have fiber_weight_fraction = 2.
  SOURCE: take the rows from FIGURE 4 only -- the 2% SCF/PEEK series of the three parameter sweeps: (a) nozzle diameter, (c) nozzle/processing temperature, (e) infill angle. Figure 4 plots three materials per panel; read ONLY the 2% SCF/PEEK curve and ignore the bare-PEEK and 5% SCF/PEEK curves. These sweeps ARE the paper's optimised ('adjusted') results.
  DO NOT emit any row from Figure 2(a). Its bars are per-material summaries -- an 'unadjusted' baseline printed with the bare-PEEK settings, and an 'adjusted' optimum. Neither is a separate printed-and-tested condition for this dataset; both are already represented by the Figure 4 sweeps. In particular do not emit the 58 MPa unadjusted value or the 96.4 MPa adjusted optimum.
```

**CF-P18**

```text
This paper tests every material at three ambient temperatures (room temperature, 110 C, 130 C). Extract ONLY the ROOM-TEMPERATURE results. Exclude the 110 C and 130 C values entirely, even though the paper reports them prominently.
```

How the prompt is assembled and how the conversation runs: [`docs/prompt.md`](../docs/prompt.md).
