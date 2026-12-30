# The Kleitman-West problem at all ranks and sizes

**Robin Gounder** (Vaionex Corporation) and **Samuel Schmidt** (Vaionex Corporation and Cornell University)  
Research preprint · 30 December 2026 · [v1.0.0](https://github.com/Kohze/kleitman-west-all-ranks/releases/tag/v1.0.0) · [Correspondence](mailto:robin@vaionex.com)

[Read the PDF](https://github.com/Kohze/kleitman-west-all-ranks/releases/download/v1.0.0/The-Kleitman-West-Problem-at-All-Ranks-and-Sizes.pdf) · [LaTeX](https://github.com/Kohze/kleitman-west-all-ranks/blob/v1.0.0/The-Kleitman-West-Problem-at-All-Ranks-and-Sizes.tex) · [BibTeX](https://github.com/Kohze/kleitman-west-all-ranks/blob/v1.0.0/The-Kleitman-West-Problem-at-All-Ranks-and-Sizes.bib) · [Download all files](https://github.com/Kohze/kleitman-west-all-ranks/releases/download/v1.0.0/The-Kleitman-West-Problem-at-All-Ranks-and-Sizes-source.zip)

We determine the maximum induced average degree of a Johnson graph to vanishing relative error uniformly over all ranks and all nontrivial family sizes. The formula uses one real binomial parameter.

Theorem 1 gives the uniform formula. Theorem 2 gives an independent quantitative estimate when the effective rank grows. For polynomial family sizes, Theorem 5 reduces the problem to bounded rank, where the asymptotic formula uses [Zeng’s fixed-rank theorem](https://arxiv.org/abs/2611.05162).

## Formal checks

The modules check finite steps in the pair-deletion induction and the order and area properties of interleaved lengths under stated hypotheses. The entropy inequalities, the combinatorial reductions and the main asymptotic theorems rely on written proofs.

[Chamber.lean](https://github.com/Kohze/kleitman-west-all-ranks/blob/v1.0.0/lean/Chamber.lean) (5) · [Reveal.lean](https://github.com/Kohze/kleitman-west-all-ranks/blob/v1.0.0/lean/Reveal.lean) (6)

The 11 [axiom reports](https://github.com/Kohze/kleitman-west-all-ranks/blob/v1.0.0/evidence/lean.txt) concern selected declarations. The [kernel log](https://github.com/Kohze/kleitman-west-all-ranks/blob/v1.0.0/evidence/kernel.txt) records the replay of all 2 modules by Lean with Mathlib as an imported dependency. The principal theorems rely on the written proofs.

## Reproduce the checks

Extract the [source archive](https://github.com/Kohze/kleitman-west-all-ranks/releases/download/v1.0.0/The-Kleitman-West-Problem-at-All-Ranks-and-Sizes-source.zip) and run the [manifest check](https://github.com/Kohze/kleitman-west-all-ranks/blob/v1.0.0/verify.py) in its top-level directory before rebuilding. This checks the distributed bytes and recorded reports.

```sh
python -B verify.py
```

Use a working copy for the remaining commands. They regenerate [evidence files](https://github.com/Kohze/kleitman-west-all-ranks/tree/v1.0.0/evidence) or the PDF. Timestamps, line endings and floating-point results may vary. Use Python 3.11 with assertions enabled and the versions listed in [requirements.txt](https://github.com/Kohze/kleitman-west-all-ranks/blob/v1.0.0/requirements.txt).

```sh
python -m pip install -r requirements.txt
python -B checks/diagrams.py
python -B checks/reveal.py
```

For the [Lean replay](https://github.com/Kohze/kleitman-west-all-ranks/blob/v1.0.0/checks/lean.py) use Git, Lean 4.34.1 through elan and a built [Mathlib checkout](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612) with dependencies under `.lake/packages`. Replace the last argument below with the checkout directory. The script checks the revision, treats warnings as errors, checks the axiom lists and runs leanchecker.

```sh
python -B checks/lean.py --mathlib PATH_TO_BUILT_MATHLIB
```

## Build the paper

Use pdfLaTeX with the packages listed in the [preamble](https://github.com/Kohze/kleitman-west-all-ranks/blob/v1.0.0/The-Kleitman-West-Problem-at-All-Ranks-and-Sizes.tex). Keep the evidence directory alongside the source and run the command three times for cross-references.

```sh
pdflatex -interaction=nonstopmode -halt-on-error The-Kleitman-West-Problem-at-All-Ranks-and-Sizes.tex
```

## Generative AI disclosure

OpenAI Codex contributed substantially to the mathematical development, checking, literature search, writing, formalization and numerical tests. This preprint awaits independent mathematical and author review.
