#!/bin/bash

clip_analysis \
--l2fcwithpval_enr_r1 inputs/764_01_STAU2.l2fc_significant_regioncalls.txt \
--inp_reads_by_loc_r1 inputs/764_01_STAU2.input.broadfeaturecounts.txt \
--l2fcwithpval_enr_r2 inputs/764_02_STAU2.l2fc_significant_regioncalls.txt \
--inp_reads_by_loc_r2 inputs/764_02_STAU2.input.broadfeaturecounts.txt \
--pickle_r1 inputs/764_01.basedon_764_01.peaks.l2inputnormnew.bed.compressed.bed.filtered.bed.pickle \
--pickle_r2 inputs/764_02.basedon_764_02.peaks.l2inputnormnew.bed.compressed.bed.filtered.bed.pickle \
--annotated_files \
inputs/764_01.basedon_764_01.peaks.l2inputnormnew.bed.compressed.bed.annotated.brianformat \
inputs/764_02.basedon_764_02.peaks.l2inputnormnew.bed.compressed.bed.annotated.brianformat \
inputs/764.01v02.IDR.out.0102merged.bed.annotated.brianformat \
--out_file outputs/clip_analysis.png
