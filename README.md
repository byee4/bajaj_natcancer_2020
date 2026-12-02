# An in vivo genome-wide CRISPR screen identifies the RNA-binding protein Staufen2 as a key regulator of myeloid leukemia

Notebooks and scripts for the STAU2 eCLIP analyses (Fig. 5a-c, Extended Data Fig. 6, metagene) in:

> Bajaj J, Hamilton M, Shima Y, Chambers K, Spinler K, Van Nostrand EL, Yee BA, Blue SM, Chen M, Rizzeri D, Chuah C, Oehler VG, Broome HE, Sasik R, Scott-Browne J, Rao A, Yeo GW, Reya T. *Nature Cancer* 2020;1(4):410-422. https://doi.org/10.1038/s43018-020-0054-2

Folder names under `notebooks/` and `scripts/` are the original analysis folders, kept so that relative `inputs/` and `outputs/` paths still make sense.

## Contents

| File | Description |
|---|---|
| `scripts/01_regionnorm/wf_region_based_enrichment_rep{1,2}.yaml` | Job files for the `wf_region_based_enrichment.cwl` workflow: counts IP and size-matched input reads per GENCODE v19 gene region and computes region-level log2 fold change and p-value, per replicate. |
| `notebooks/01_regionnorm/check_pvalues.ipynb` | Checks that all -log10 p-values in the region-level enrichment outputs are non-negative. |
| `scripts/0X_clip_figure/run_plot_compare_rbp_enriched_regions.sh` | Plots per-gene region enrichment of replicate 1 against replicate 2 (`plot_compare_rbp_enriched_regions`). |
| `scripts/0X_clip_figure/run_clip_analysis.sh` | Runs `clip_analysis` on the region enrichment tables, the motif/k-mer pickles from `00_motifs` and the annotated peak files to make a summary figure. |
| `notebooks/00_motifs/filter_input_norm.ipynb` | Keeps per-replicate input-normalized peaks with log2 fold change >= 3 and -log10 p >= 3. |
| `scripts/00_motifs/run_analyze_motifs.sh`, `run_analyze_motifs_reps.sh` | Run `analyze_motifs` (6-mer enrichment against 3 random shuffles, plus HOMER by region) on the IDR peaks and on each filtered replicate. |
| `notebooks/02_annotate/convert_eric_formatted_annotated_to_brians.ipynb` | Filters replicate peaks (both scores >= 3) and converts annotated peak files to a gene ID/gene name/region format using GENCODE v19. |
| `notebooks/03_GO/plot_go_outputs.ipynb` | GO enrichment of genes with an IDR peak against all GENCODE v19 protein-coding genes (hypergeometric test, Bonferroni p <= 0.05); plots biological process, molecular function and cellular component terms. |
| `notebooks/04_region_pie_charts/region_pie_charts.ipynb` | Pie charts of IDR peak locations (CDS, 5'UTR, 3'UTR, proximal/distal intron, intergenic) next to genomic and exonic region sizes. |
| `notebooks/05_bound_genes_figure/plot_bound_genes.ipynb` | Bound-gene sets for each replicate and the IDR peaks (Venn diagram); writes annotated peak tables with gene names. |
| `scripts/06_makebigwigfiles/run_make_bigwigs.sh` | Makes normalized strand-specific bigWig files from the IP and input BAMs. |
| `notebooks/09_metagene_plot/choose_genes_to_overlap.ipynb` | Keeps IDR peaks assigned to a single gene (7,168 peaks), writes a bigBed, and restricts CDS/UTR annotations to bound genes. |
| `scripts/09_metagene_plot/run_rbp-maps.sh` | Plots the CDS/UTR metagene of those peaks with `plot_map` from rbp-maps. |
| `scripts/10_trackhubs/run_maketrackhubs.sh` | Builds a UCSC track hub from the normalized IP and input bigWig files (`maketrackhubs`, hg19). |
| `scripts/11_rnastructure/run_slop.sh`, `run_getfasta.sh` | Add flanks equal to peak length on each side of IDR peaks and extract stranded sequences. As saved, the active commands use the RBFOX2 (204) IDR peaks; the STAU2 (764) commands are commented out. |
| `scripts/11_rnastructure/rbfox2_ps/run_RNAfold.sh` | Runs `RNAfold -p` on the flanked RBFOX2 peak sequences. |
| `scripts/11_rnastructure/run_meredith_scripts.sh` | Computes per-base pairing probabilities and Shannon entropy from RNAfold dot plots (helper scripts not included). |
| `notebooks/11_rnastructure/plot_entropy_values.ipynb` | Compares mean base-pairing probability of upstream, peak and downstream regions against random shuffles; violin/swarm plot. As saved, `input_dir` points to the RBFOX2 folder. |
| `notebooks/GEO/add_randomer.ipynb`, `scripts/GEO/add_randomer.sh` | Add the barcode/randomer back to the demultiplexed eCLIP FASTQs before GEO submission (GSE134971). |

## Tools and versions (from the paper)

- eCLIP processing: Yeo lab eCLIP pipeline (https://github.com/yeolab/eclip); RepBase 18.05, STAR 2.4.0i, hg19; CLIPper peaks, input normalization, IDR 2.0.2.
- Annotation: GENCODE v19 (hg19).
- Motifs: HOMER. Structure: ViennaRNA RNAfold.
- Yeo lab tools used by the scripts: `clip_analysis`/`analyze_motifs`, `makebigwigfiles`, rbp-maps (`plot_map`), region-based enrichment CWL workflow.

eCLIP read processing and IDR peak calling were done separately (peak files were taken from the eCLIP pipeline outputs) and are not included. The CRISPR screen, shSTAU2 RNA-seq, network and ChIP-seq analyses were done by co-authors and are not included here.

## Notes

- Notebooks ran under Python 2.7 (`00_motifs`, `01`, `02`, `03`, `05`, `GEO`) or Python 3.6 (`04`, `09`, `11`), per each notebook's kernelspec.
- Notebook outputs and execution counts were cleared.
- Paths (`inputs/`, `outputs/`, `/projects/...`, `/home/bay001/...`) refer to the original working directories on the UCSD TSCC cluster. Input data are not included.

## License

See `LICENSE` (UC Regents, non-commercial academic use).
