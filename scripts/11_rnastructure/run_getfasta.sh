#!/bin/bash

bedtools getfasta \
-fi inputs/all.fa \
-fo inputs/204.01v02.IDR.out.0102merged.flanked.fa \
-bed inputs/204.01v02.IDR.out.0102merged.flanked.bed \
-s

# bedtools getfasta \
# -fi inputs/all.fa \
# -fo inputs/764.01v02.IDR.out.0102merged.middle.flanked.fa \
# -bed inputs/764.01v02.IDR.out.0102merged.middle.flanked.bed \
# -s 

# bedtools getfasta \
# -fi inputs/all.fa \
# -fo inputs/764.01v02.IDR.out.0102merged.short.flanked.fa \
# -bed inputs/764.01v02.IDR.out.0102merged.short.flanked.bed \
# -s 

# bedtools getfasta \
# -fi inputs/all.fa \
# -fo inputs/764.01v02.IDR.out.0102merged.wflankx3.fa \
# -bed inputs/764.01v02.IDR.out.0102merged.wflankx3.bed \
# -s 
