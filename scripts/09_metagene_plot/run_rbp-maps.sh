#!/bin/bash

plot_map \
--peak outputs/764.01v02.IDR.out.0102merged.bed.annotated.brianformat.filtered.bed.sorted.bb \
--output outputs/764.01v02.IDR.out.0102merged.bed.annotated.brianformat.filtered.metagene.svg \
--event metagene \
--annotations \
outputs/hg19_v19_cds.bed.bound \
outputs/hg19_v19_three_prime_utrs.bed.bound \
outputs/hg19_v19_five_prime_utrs.bed.bound \
--annotation_type \
cds \
utr3 \
utr5
