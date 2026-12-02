#!/bin/bash

analyze_motifs \
--peaks inputs/764.01v02.IDR.out.0102merged.bed \
--species hg19 \
--k 6 \
--nrand 3 \
--out_pickle_file outputs/764.01v02.IDR.out.0102merged.bed.pickle \
--out_file outputs/764.01v02.IDR.out.0102merged.bed.motifs.svg \
--out_homer_dir outputs/764.01v02.IDR.out.0102merged.bed.motifs_dir \
--genome_fasta inputs/all.fa

