#!/bin/bash
#PBS -N addrandomer
#PBS -o add_randomer.sh.out
#PBS -e add_randomer.sh.err
#PBS -V
#PBS -l walltime=8:00:00
#PBS -l nodes=1:ppn=1
#PBS -A yeo-group
#PBS -q home
#PBS -t 1-9

# Go to the directory from which the script was called
cd $PBS_O_WORKDIR
cmd[1]="/home/bay001/anaconda2/envs/python2-essential/bin/python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R1_001.B06_764_01_STAU2.fastq.gz -o /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R1_001.B06_764_01_STAU2.addbarcode.fastq.gz -b B06"
cmd[2]="/home/bay001/anaconda2/envs/python2-essential/bin/python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R1_001.D08fixed_764_02_STAU2.fastq.gz -o /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R1_001.D08fixed_764_02_STAU2.addbarcode.fastq.gz -b D08fixed"
cmd[3]="/home/bay001/anaconda2/envs/python2-essential/bin/python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R1_001.C01_764_02_STAU2.fastq.gz -o /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R1_001.C01_764_02_STAU2.addbarcode.fastq.gz -b C01"
cmd[4]="/home/bay001/anaconda2/envs/python2-essential/bin/python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R1_001.A01_764_01_STAU2.fastq.gz -o /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R1_001.A01_764_01_STAU2.addbarcode.fastq.gz -b A01"
cmd[5]="/home/bay001/anaconda2/envs/python2-essential/bin/python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R2_001.A01_764_01_STAU2.fastq.gz -o /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R2_001.A01_764_01_STAU2.addrandomer.fastq.gz"
cmd[6]="/home/bay001/anaconda2/envs/python2-essential/bin/python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R2_001.B06_764_01_STAU2.fastq.gz -o /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R2_001.B06_764_01_STAU2.addrandomer.fastq.gz"
cmd[7]="/home/bay001/anaconda2/envs/python2-essential/bin/python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R2_001.C01_764_02_STAU2.fastq.gz -o /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R2_001.C01_764_02_STAU2.addrandomer.fastq.gz"
cmd[8]="/home/bay001/anaconda2/envs/python2-essential/bin/python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R2_001.D08fixed_764_02_STAU2.fastq.gz -o /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_IP1_2_S1_L000_R2_001.D08fixed_764_02_STAU2.addrandomer.fastq.gz"
cmd[9]="/home/bay001/anaconda2/envs/python2-essential/bin/python /home/bay001/projects/codebase/bfx/pyscripts/clipseq/add_randomer.py -i /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_input_S2_L000_R2_001.unassigned.fastq.gz -o /home/bay001/projects/jeevisha_stau2_20180314/permanent_data/GEO/Stau2K562_input_S2_L000_R2_001.unassigned.addrandomer.fastq.gz"
eval ${cmd[$PBS_ARRAYID]}

