# rdacca.hp partitions the Stewart-Love redundancy index reported by candisc::redundancy()
# among predictors (or groups of predictors).
# See dev/TASKS.md, "Partitioning redundancy among predictors (rdacca.hp)"
#
# Result (2026-12-02, rdacca.hp 1.1.4): the RDA R2 of scale(Y) on X equals
# redundancy(cc)$Y.redun (0.2774); with roles swapped it equals X.redun (0.2235).
suppressPackageStartupMessages({library(rdacca.hp); library(candisc)})
data(Rohwer, package = "heplots")
X <- as.data.frame(Rohwer[, 6:10])   # PA tests
Y <- Rohwer[, 3:5]                    # SAT, PPVT, Raven

cc <- cancor(as.matrix(X), as.matrix(Y), set.names = c("PA", "Ability"))
cat("=== candisc::redundancy ===\n"); print(redundancy(cc))

cat("\n=== RDA R2 of standardized Y on X (should equal total Y|X) ===\n")
print(vegan::RsquareAdj(vegan::rda(scale(Y) ~ ., data = X)))

# Commonality analysis ($Var.part, 2^p - 1 fractions, some negative)
# and hierarchical partitioning ($Hier.part, Shapley shares summing to the total)
cat("\n=== rdacca.hp: individual PA tests, R2 ===\n")
print(rdacca.hp(scale(Y), X, method = "RDA", type = "R2", var.part = TRUE))

cat("\n=== rdacca.hp: grouped predictors, adjR2 ===\n")
iv <- list(single = X[, c("n", "s")], combined = X[, c("ns", "na", "ss")])
print(rdacca.hp(scale(Y), iv, method = "RDA", type = "adjR2", var.part = TRUE))

cat("\n=== Swap roles: X|Y via PA tests as response ===\n")
print(rdacca.hp(scale(X), as.data.frame(Y), method = "RDA", type = "R2"))
