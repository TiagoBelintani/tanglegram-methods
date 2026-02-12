# Tanglegram Methods for Phylogenetic Tree Comparison

This repository provides a reproducible workflow to generate tanglegrams
for comparing phylogenetic trees (e.g., ML vs Bayesian) using R.

The workflow is based on:

- ape
- phytools
- TreeDist

---

## Purpose

This repository allows:

- Verification of taxon identity consistency
- Standardized rooting
- Robinson–Foulds distance calculation
- Generation of publication-quality tanglegrams

---

## Requirements

Install required packages in R:

```r
install.packages(c("ape", "phytools", "TreeDist"))
```

---

## Usage

1. Place two NEXUS trees in the working directory.
2. Edit the file names inside `scripts/tanglegram_phytools.R`.
3. Run the script in R.
4. The SVG output will be exported to the working directory.

---

## Workflow Summary

1. Read trees
2. Clean tip labels
3. Check taxon consistency
4. Standardize rooting
5. Compute RF distance
6. Align topology order
7. Generate tanglegram
8. Export SVG

---

## Interpretation

- RF = 0 → identical topology
- RF < 0.1 → highly congruent
- RF > 0.3 → substantial conflict

---

## Citation

Revell, L.J. (2012) phytools: An R package for phylogenetic comparative biology.

---

## License

MIT License

Tiago Belintani 2026 *Brave the Sun*
