#!/bin/bash

bedtools slop -i inputs/204.01v02.IDR.out.0102merged.bed \
-g /projects/ps-yeolab4/genomes/hg19/hg19.chrom.sizes \
-b 1 \
-pct > inputs/204.01v02.IDR.out.0102merged.flanked.bed

# bedtools slop -i inputs/764.01v02.IDR.out.0102merged.middle.bed \
# -g /projects/ps-yeolab4/genomes/hg19/hg19.chrom.sizes \
# -b 1 \
# -pct > inputs/764.01v02.IDR.out.0102merged.middle.flanked.bed

