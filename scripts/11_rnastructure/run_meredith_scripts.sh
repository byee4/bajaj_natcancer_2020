#!/bin/bash

for PS in $( ls rbfox2_ps/*.ps ); do
  python getBPprobs_rnafold.py -i ${PS} > ${PS}.bpprobs
  python shannonEntropy_rnafold.py -i ${PS} > ${PS}.shannon
done
