# Wheat Multi-Omics Integration

Integration of rhizosphere metagenomics, root metabolomics and plant phenomics to
link microbial community composition and function to plant metabolism and growth
in wheat under urea, novel urease inhibitor (NUI) and nitrification inhibitor
treatments.

The integration uses multiblock sparse PLS-DA (DIABLO) from
[mixOmics](http://mixomics.org/). 

<p align="center"> 
  <sub><i>Not this DIABLO:
</p>
<p align="center">  
  <img src="https://images.steamusercontent.com/ugc/782995423562557172/FAE087A888C517EEA22341D1B537AA63DD23B175/?imw=5000&imh=5000&ima=fit&impolicy=Letterbox&imcolor=%23000000&letterbox=false" width="350" alt="Diablo the video game">
  <br>
   <sub><i>It's this one: <a href="http://mixomics.org/mixdiablo/">Data Integration Analysis for Biomarker discovery using Latent cOmponents</a>.</i></sub> 
</p>

It identifies sets of microbial taxa, KEGG
orthologs, metabolites and plant traits that vary together and separate the
treatments.

> [!NOTE]
> This analysis is part of a manuscript in preparation and of a PhD thesis that
> is currently under examination. Methods and results may change. Expect frequent
> updates to this repository.

## Related repository

The metagenomic inputs (taxon and KO abundance tables) are produced by
[soil-metagenome-workflow](https://github.com/hmdiasoliveira/soil-metagenome-workflow),
i.e., the long-read Nanopore processing pipeline for the same samples.

## Overview

### Study design

- **Host:** wheat (*Triticum aestivum*)
- **Treatments (8):** CtNull (no N), CtA, CtU (urea only), NBPT, BQ1, BromCat, Cat, Hyd
- **Soil fractions:** Rhizosphere (Rz) and Rhizoplane (Rp)
- **Data blocks:**

| Block | Source | Features |
|---|---|---|
| Taxa | Nanopore metagenomics | Genus-level relative abundance |
| Functions | Nanopore metagenomics | KEGG ortholog (KO) relative abundance |
| Metabolites | GC-MS | Root and rhizosphere metabolite data |
| Phenomics | Multispectral imaging | Plant growth and spectral traits |

### Workflow

```
Input tables (samples × features) + sample metadata
    ↓
01  Load & match samples         keep samples present in every block;
                                 keep Rz / Rp, drop Bulk and T0
    ↓
02  Preprocess each block        prevalence filter; CLR for compositional
                                 microbiome data; log + scaling for
                                 metabolites; near-zero-variance removal
    ↓
03  Single-omics exploration     PCA and PLS-DA per block
    ↓
04  DIABLO integration           tune keepX → block.splsda → performance,
                                 sample plots, circos, loadings
```

### Analysis decisions

- **Bulk soil is excluded** and **T0 baseline soils are not pooled** with Rz/Rp,
  following the same rules as the metagenomics analysis.
- **Microbiome blocks are treated as compositional.** Relative abundances get a
  small offset and a centred log-ratio (CLR) transform. This also removes the
  biomass difference between treatments (CtNull has much lower total microbial
  DNA), aiming at the integration reflecting composition and not biomass.
- **Rz and Rp are integrated separately** (set `FRACTION` in `00_setup.R`),
  because microbial composition differs between them.
- **Only matched samples are used.** DIABLO needs the same samples in every
  block.

```
wheat-multiomics-integration/
├── data/
│   ├── raw/          input tables (not tracked by git; see data/README.md)
│   └── processed/    matched and transformed blocks (not tracked)
├── outputs/          figures and result tables (not tracked)
└── scripts/
    ├── 00_setup.R
    ├── 01_load_and_match.R
    ├── 02_preprocess.R
    ├── 03_single_omics.R
    └── 04_diablo.R
```

## Quick start

### Requirements

- R ≥ 4.3
- CRAN: `dplyr`, `tidyr`, `readr`, `ggplot2`
- Bioconductor: `mixOmics`

`00_setup.R` installs any missing packages.

### Installation

```bash
git clone https://github.com/hmdiasoliveira/nui-wheat-multiomics.git
cd nui-wheat-multiomics
Rscript install.R
```

`install.R` installs all required packages once. `scripts/00_setup.R` holds the
shared settings (soil fraction, treatments, file names, paths) and is loaded
automatically by every other script. It also installs any missing packages.

### Running

1. Put the input tables in `data/raw/` in the format described in
   [`data/README.md`](data/README.md).
2. Set `FRACTION` (`"Rz"` or `"Rp"`) in `scripts/00_setup.R`.
3. Run the scripts in order from the repository root:

```r
source("scripts/01_load_and_match.R")
source("scripts/02_preprocess.R")
source("scripts/03_single_omics.R")
source("scripts/04_diablo.R")
```

## Data availability

The sequencing data are under embargo and will be deposited in the
[European Nucleotide Archive (ENA)](https://www.ebi.ac.uk/ena). Metabolomics and
phenomics data will be released with the associated publication. Accession
numbers will be added here.

## Citation

If you use this code, please cite:

```bibtex
@misc{diasdeoliveira2026multiomics,
  author    = {Dias de Oliveira, Heber},
  title     = { "nui-wheat-multiomics: Multi-omics integration of wheat rhizosphere metagenomics, metabolomics and phenomics"},
  year      = {2026},
  publisher = {GitHub},
  url       = {"https://github.com/hmdiasoliveira/nui-wheat-multiomics"}
}
```

and the mixOmics package and DIABLO method:

> Rohart F, Gautier B, Singh A, Lê Cao K-A (2017). mixOmics: An R package for
> 'omics feature selection and multiple data integration. *PLoS Computational
> Biology* 13(11): e1005752.

> Singh A, Shannon CP, Gautier B, Rohart F, Vacher M, Tebbutt SJ, Lê Cao K-A
> (2019). DIABLO: an integrative approach for identifying key molecular drivers
> from multi-omics assays. *Bioinformatics* 35(17): 3055–3062.

## License

[MIT License](LICENSE)

## Contact

- **Author:**         Héber Miguel Dias de Oliveira
- **Institution:**    School of BioSciences, The University of Melbourne;
                      Research School of Biology, Australian National University
- **Supervisors:**    Prof. Uta Wille, Dr Sneha Gupta,
                      Prof. Ulrike Mathesius, Prof. Ute Roessner

---

> 🚧 **This repository is under construction.** Expect frequent updates and
> changes to scripts, documentation and structure.
