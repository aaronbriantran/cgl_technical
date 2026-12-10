library(HardyWeinberg)

geno_counts <- read.table("qc/geno_counts.gcount", header = TRUE, comment.char = "")
X <- as.matrix(geno_counts[, c("HOM_REF_CT", "HET_REF_ALT_CTS", "TWO_ALT_GENO_CTS")])
colnames(X) <- c("AA", "AB", "BB")
rownames(X) <- geno_counts$ID
print(X)
#HWQqplot(X, nsim = 10, logplot=TRUE, main="Observed QQ HWE-Null", mm=15)