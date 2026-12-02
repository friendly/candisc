# What does rdacca.hp export and compute? (no vignettes or data on CRAN)
# See dev/TASKS.md, "Partitioning redundancy among predictors (rdacca.hp)"
library(rdacca.hp)
cat("Version:", as.character(packageVersion("rdacca.hp")), "\n")
d <- packageDescription("rdacca.hp")
cat("Imports:", d$Imports, "\nDepends:", d$Depends, "\nSuggests:", d$Suggests, "\n\n")
cat("Exports:\n"); print(getNamespaceExports("rdacca.hp"))
cat("\nrdacca.hp args:\n"); print(args(rdacca.hp))

# Which methods are supported, and what is the criterion?
# Note: method = "CCA" is vegan::cca(), canonical *correspondence* analysis.
src <- deparse(rdacca.hp)
cat("\nLines mentioning method/type/cca/rda/dbRDA:\n")
cat(grep("method|type|cca|dbRDA|adjR2|Rsquare", src, value = TRUE)[1:40], sep = "\n")
