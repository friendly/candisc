# candisc: tasks

- ✔️ **DONE 2026-11-24 (1.1.3)** **Overlapping labels for group means in `heplot.candisc()`.** Found 2026-11-21 in the
  blog draft "On Extending `lm()` Methods to `"mlm"`" (friendly.github.io,
  `blog/drafts/MLM-extensions/`), Pottery canonical HE plot: the IsleThorns and AshleyRails
  labels print on top of each other, because their means are close in canonical space.
  - `heplots::heplot.mlm()` always draws the mean labels with `text(..., pos = 3)`
    (`R/heplot.R`, ~line 615), with no way to change it.
  - `heplot.candisc()` passes `factor.means = term` to `heplot()` itself (lines ~234 and ~306),
    so a user can't turn the means off and label them by hand.
  - Fix idea: a `means.pos` argument (recycled over the means, like `label.pos` for the
    ellipses) in `heplot.mlm()`, passed through by `heplot.candisc()`. That needs a heplots
    change first. Possibly also `means.cex` / `means.col`.
  - Done: `means.pos` added to `heplot.mlm()` in heplots 1.8.7 (recycled, or named by level);
    it reaches `heplot()` through `...`. Here: documented, used in the Pottery example,
    `Depends: heplots (>= 1.8.7)`, and `factor.means` is now an argument of `heplot.candisc()`
    and `heplot3d.candisc()`. Not done: `means.cex` / `means.col`.

- [ ] **Partitioning redundancy among predictors (rdacca.hp).** Noted 2026-12-02.
  [rdacca.hp](https://cran.r-project.org/package=rdacca.hp) (1.1.4) splits the R² of a
  vegan RDA / dbRDA / CCA among predictors or groups of predictors. Its `"CCA"` is canonical
  *correspondence* analysis, not `cancor()`.
  - Papers: Lai, J. (2026), Extension of the rdacca.hp package to grouped predictors and advanced
    variation partitioning in canonical analyses, *Current Biodiversity*, 1,
    https://doi.org/10.3724/cbd.20260009 (local copy: `C:\Dropbox\Documents\papers\Lai-rdacca-hp.pdf`).
    The original is Lai, Zou, Zhang & Peres-Neto (2022), *Methods in Ecology and Evolution*,
    13(4), 782–788, https://doi.org/10.1111/2041-210X.13800 (confirmed from the 2026 paper's
    reference list).
  - Connection to candisc: `rdacca.hp(scale(Y), X, method = "RDA", type = "R2")` has total =
    `redundancy(cc)$Y.redun` (Stewart–Love index; 0.2774 for `Rohwer`), and with roles swapped
    total = `X.redun` (0.2235). Verified in `dev/rdacca-hp-redundancy.R`.
  - It gives (a) commonality analysis, `$Var.part`: 2^p − 1 Venn fractions, some negative (suppression),
    readable only for a few predictor *groups*; and (b) hierarchical partitioning, `$Hier.part`:
    "average shared variance" (ASV) shares that sum to the total redundancy.
  - From the 2026 paper:
    - ASV (Individual = Unique + Average.share) gives the same result as LMG "averaging over
      orderings" (Lindeman, Merenda & Gold 1980; Kruskal & Majors 1989), hierarchical partitioning
      (Chevan & Sutherland 1991), dominance analysis (Budescu 1993) and Shapley values
      (Lipovetsky & Conklin 2001). So, for one response, this is the same as relaimpo's `lmg`;
      the only new thing is applying it to a multivariate R².
    - What the paper adds is **grouped predictors**: `iv` given as a list of data frames. The main
      point is that a group's share computed directly is *not* the sum of its members' individual
      shares, because grouping changes what counts as unique and what counts as shared. In the
      `mite` example the groups' ranking changes. The author says groups should be defined a
      priori, not tuned after looking at the results.
    - Plots: `plot.rdaccahp()` draws bar plots of individual effects and, for ≤ 4 groups, a Venn
      diagram of the commonality fractions, like `vegan::plot.varpart()` (Fig. 3, 4 ellipses). For
      more groups it uses UpSet plots from **upset.hp** (Ying, Liu & Lai 2026, *Data Intelligence*
      8:296–308, https://doi.org/10.3724/2096-7004.di.2025.0200), which combines the commonality
      bars with an ASV bar chart (Fig. 4).
    - The paper recommends `type = "adjR2"` (Peres-Neto et al. 2006). The cost is 2^p model fits;
      the author lists computational efficiency as future work.
    - There's nothing on canonical *correlation*, and nothing per dimension.
  - Natural fit for candisc's MLMs: in `candisc()` / `heplot()` a model term (e.g. a factor's dummy
    columns, or a polynomial) is a predictor *group*. So grouped ASV could split the redundancy of
    Y among model *terms*. That's a relative-importance companion to the per-term HE plots, and
    each term's df is handled automatically by treating it as one group.
  - What it doesn't do: partition the ρᵢ² or separate canonical dimensions; it works in one
    direction only (Y|X or X|Y).
  - Options: (1) a vignette section or `?redundancy` example, with rdacca.hp in `Suggests`. It
    `Depends` on vegan and ggplot2, so it shouldn't be a hard dependency. (2) Compute the
    ASV shares natively in `redundancy()` or a helper: fit the redundancy for all 2^k subsets of
    the k predictors or groups (terms) and average each one's gains. This is cheap when k is the
    number of model terms.
