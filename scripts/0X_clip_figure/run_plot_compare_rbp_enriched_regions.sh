#!/bin/bash

plot_compare_rbp_enriched_regions \
--l2fcwithpval_enr_r1 inputs/764_01_STAU2.l2fc_significant_regioncalls.txt \
--l2fcwithpval_enr_r2 inputs/764_02_STAU2.l2fc_significant_regioncalls.txt \
--out_file outputs/compare_rbp_enriched_regions.pdf
