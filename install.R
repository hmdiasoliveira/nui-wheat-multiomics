# install.R
# Run once to install everything this repository needs:
#   Rscript install.R

options(repos = c(CRAN = "https://cloud.r-project.org"))

cran_pkgs <- c("dplyr", "tidyr", "readr", "ggplot2", "viridisLite", "BiocManager")
install.packages(setdiff(cran_pkgs, rownames(installed.packages())))

if (!requireNamespace("mixOmics", quietly = TRUE)) {
  BiocManager::install("mixOmics", update = FALSE, ask = FALSE)
}

cat("mixOmics version:", as.character(packageVersion("mixOmics")), "\n")
