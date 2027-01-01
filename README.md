# The Kleitman-West problem at all ranks and sizes

> **Priority notice · 1 January 2027**
>
> Wren Aquila has priority for the uniform leading asymptotic in Theorem 1 and the boundary regime of Corollary 6. Please cite [Aquila, *The Kleitman–West edge count at all ranks*](https://hexagonmath.org/2612.09758v1), published on 28 December 2026, two days before our first release. We make no priority claim for those results.
>
> Our contributions here are an alternative proof, the quantitative entropy estimate in Theorem 2 and the bounded-rank reduction in Theorem 5.

**Robin Gounder** (Vaionex Corporation) and **Samuel Schmidt** (Vaionex Corporation and Cornell University)  
Research preprint · 30 December 2026 · [Attribution correction](https://github.com/Kohze/kleitman-west-all-ranks/releases/tag/attribution-2027-01-01) · [Correspondence](mailto:robin@vaionex.com)

[Read the PDF](https://github.com/Kohze/kleitman-west-all-ranks/releases/download/attribution-2027-01-01/The-Kleitman-West-Problem-at-All-Ranks-and-Sizes.pdf) · [LaTeX](https://github.com/Kohze/kleitman-west-all-ranks/blob/attribution-2027-01-01/The-Kleitman-West-Problem-at-All-Ranks-and-Sizes.tex) · [BibTeX](https://github.com/Kohze/kleitman-west-all-ranks/blob/attribution-2027-01-01/The-Kleitman-West-Problem-at-All-Ranks-and-Sizes.bib) · [Download all files](https://github.com/Kohze/kleitman-west-all-ranks/releases/download/attribution-2027-01-01/The-Kleitman-West-Problem-at-All-Ranks-and-Sizes-source.zip)

## Prior work and scope

Our [30 December release](https://github.com/Kohze/kleitman-west-all-ranks/releases/tag/v1.0.0) used a different parametrization of the same leading term. Aquila chooses the closest binomial size in logarithmic scale. Our formulation rounds a real binomial parameter.

Our proof uses an entropy estimate obtained by deleting a random occupied and vacant position (Theorem 2). For polynomial family sizes Theorem 5 bounds the relative error when reducing to rank 2d + 1 for families of size at most b^d. The fixed-rank asymptotic uses [Zeng’s theorem](https://arxiv.org/abs/2611.05162).

## Formal checks

The modules check finite steps in the pair-deletion induction and the order and area properties of interleaved lengths under stated hypotheses. The entropy inequalities, the combinatorial reductions and the main asymptotic theorems rely on written proofs.

[Chamber.lean](https://github.com/Kohze/kleitman-west-all-ranks/blob/attribution-2027-01-01/lean/Chamber.lean) (5) · [Reveal.lean](https://github.com/Kohze/kleitman-west-all-ranks/blob/attribution-2027-01-01/lean/Reveal.lean) (6)

The 11 [axiom reports](https://github.com/Kohze/kleitman-west-all-ranks/blob/attribution-2027-01-01/evidence/lean.txt) concern selected declarations. The [kernel log](https://github.com/Kohze/kleitman-west-all-ranks/blob/attribution-2027-01-01/evidence/kernel.txt) records the replay of all 2 modules by Lean with Mathlib as an imported dependency. The principal theorems rely on the written proofs.

## Reproduce the checks

Extract the [source archive](https://github.com/Kohze/kleitman-west-all-ranks/releases/download/attribution-2027-01-01/The-Kleitman-West-Problem-at-All-Ranks-and-Sizes-source.zip) and run the [manifest check](https://github.com/Kohze/kleitman-west-all-ranks/blob/attribution-2027-01-01/verify.py) in its top-level directory before rebuilding. This checks the distributed bytes and recorded reports.

```sh
python -B verify.py
```

Use a working copy for the remaining commands. They regenerate [evidence files](https://github.com/Kohze/kleitman-west-all-ranks/tree/attribution-2027-01-01/evidence) or the PDF. Timestamps, line endings and floating-point results may vary. Use Python 3.11 with assertions enabled and the versions listed in [requirements.txt](https://github.com/Kohze/kleitman-west-all-ranks/blob/attribution-2027-01-01/requirements.txt).

```sh
python -m pip install -r requirements.txt
python -B checks/diagrams.py
python -B checks/reveal.py
```

For the [Lean replay](https://github.com/Kohze/kleitman-west-all-ranks/blob/attribution-2027-01-01/checks/lean.py) use Git, Lean 4.34.1 through elan and a built [Mathlib checkout](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612) with dependencies under `.lake/packages`. Replace the last argument below with the checkout directory. The script checks the revision, treats warnings as errors, checks the axiom lists and runs leanchecker.

```sh
python -B checks/lean.py --mathlib PATH_TO_BUILT_MATHLIB
```

## Build the paper

Use pdfLaTeX with the packages listed in the [preamble](https://github.com/Kohze/kleitman-west-all-ranks/blob/attribution-2027-01-01/The-Kleitman-West-Problem-at-All-Ranks-and-Sizes.tex). Keep the evidence directory alongside the source and run the command three times for cross-references.

```sh
pdflatex -interaction=nonstopmode -halt-on-error The-Kleitman-West-Problem-at-All-Ranks-and-Sizes.tex
```

## Generative AI disclosure

OpenAI Codex contributed substantially to the mathematical development, checking, literature search, writing, formalization and numerical tests. This preprint awaits independent mathematical and author review.
