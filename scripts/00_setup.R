# 00_setup.R
# Shared settings, packages and paths. Sourced by every other script.

# ---- Settings ---------------------------------------------------------------

FRACTION <- "Rz"          # "Rz" or "Rp": the soil fraction to integrate
SEED     <- 42            # for reproducible cross-validation

TREATMENTS <- c("CtNull", "CtA", "CtU", "NBPT", "BQ1", "BromCat", "Cat", "Hyd")

BLOCK_FILES <- c(
  taxa        = "taxa.csv",
  functions   = "functions.csv",
  metabolites = "metabolites.csv",
  phenomics   = "phenomics.csv"
)

# Blocks treated as compositional (CLR-transformed in 02_preprocess.R)
COMPOSITIONAL_BLOCKS <- c("taxa", "functions")

# Prevalence filter for microbiome blocks: keep features present (> 0)
# in at least this fraction of samples
MIN_PREVALENCE <- 0.10

# ---- Paths ------------------------------------------------------------------

PATHS <- list(
  raw       = file.path("data", "raw"),
  processed = file.path("data", "processed"),
  outputs   = file.path("outputs", FRACTION)
)
dir.create(PATHS$processed, recursive = TRUE, showWarnings = FALSE)
dir.create(PATHS$outputs,   recursive = TRUE, showWarnings = FALSE)

# ---- Packages ---------------------------------------------------------------

cran_pkgs <- c("dplyr", "tidyr", "readr", "ggplot2")
bioc_pkgs <- c("mixOmics")

missing_cran <- cran_pkgs[!vapply(cran_pkgs, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_cran)) install.packages(missing_cran)

missing_bioc <- bioc_pkgs[!vapply(bioc_pkgs, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_bioc)) {
  if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
  BiocManager::install(missing_bioc, update = FALSE)
}

suppressPackageStartupMessages({
  library(dplyr)
  library(tidyr)
  library(readr)
  library(ggplot2)
  library(mixOmics)
})

set.seed(SEED)

# Viridis colours for treatments, matching the thesis figures
TREATMENT_COLOURS <- setNames(viridisLite::viridis(length(TREATMENTS)), TREATMENTS)
