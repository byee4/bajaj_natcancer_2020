#!/bin/bash

analyze_motifs \
--peaks outputs/764_01.basedon_764_01.peaks.l2inputnormnew.bed.compressed.bed.filtered.bed \
--species hg19 \
--k 6 \
--nrand 3 \
--out_pickle_file outputs/764_01.basedon_764_01.peaks.l2inputnormnew.bed.compressed.bed.filtered.bed.pickle \
--out_file outputs/764_01.basedon_764_01.peaks.l2inputnormnew.bed.compressed.bed.filtered.bed.motifs.svg \
--out_homer_dir outputs/764_01.basedon_764_01.peaks.l2inputnormnew.bed.compressed.bed.filtered.bed.motifs_dir \
--genome_fasta inputs/all.fa

analyze_motifs \
--peaks outputs/764_02.basedon_764_02.peaks.l2inputnormnew.bed.compressed.bed.filtered.bed \
--species hg19 \
--k 6 \
--nrand 3 \
--out_pickle_file outputs/764_02.basedon_764_02.peaks.l2inputnormnew.bed.compressed.bed.filtered.bed.pickle \
--out_file outputs/764_02.basedon_764_02.peaks.l2inputnormnew.bed.compressed.bed.filtered.bed.motifs.svg \
--out_homer_dir outputs/764_02.basedon_764_02.peaks.l2inputnormnew.bed.compressed.bed.filtered.bed.motifs_dir \
--genome_fasta inputs/all.fa


