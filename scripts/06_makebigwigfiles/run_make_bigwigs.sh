#!/bin/bash

makebigwigfiles \
--bam Stau2K562_input_S2_L000_R1_001.unassigned.adapterTrim.round2.rmRep.rmDup.sorted.r2.bam \
--genome /projects/ps-yeolab/genomes/hg19/hg19.chrom.sizes \
--bw_pos Stau2K562_input_S2_L000_R1_001.unassigned.adapterTrim.round2.rmRep.rmDup.sorted.r2.norm.pos.bw \
--bw_neg Stau2K562_input_S2_L000_R1_001.unassigned.adapterTrim.round2.rmRep.rmDup.sorted.r2.norm.neg.bw

makebigwigfiles \
--bam 764_02_STAU2.merged.r2.bam \
--genome /projects/ps-yeolab/genomes/hg19/hg19.chrom.sizes \
--bw_pos 764_02_STAU2.merged.r2.norm.pos.bw \
--bw_neg 764_02_STAU2.merged.r2.norm.neg.bw

makebigwigfiles \
--bam 764_01_STAU2.merged.r2.bam \
--genome /projects/ps-yeolab/genomes/hg19/hg19.chrom.sizes \
--bw_pos 764_01_STAU2.merged.r2.norm.pos.bw \
--bw_neg 764_01_STAU2.merged.r2.norm.neg.bw


