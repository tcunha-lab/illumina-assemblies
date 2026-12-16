#!/bin/bash

## Assembly with SPAdes
## Sofia Orellana, August 2025

# Edit the file paths and sample name below for your specific files

# Activate conda environment
source /home/sofiorellana/miniconda3/etc/profile.d/conda.sh
conda activate illuminagenomes

# Move to scratch project
cd /scratch/sofiorellana/eastern_pacific/genome_assemblies

# EDIT THESE LINES FOR YOUR SAMPLE:
SAMPLE="Lottia-filosa-USNM1665118"
R1="/scratch/sofiorellana/eastern_pacific/genome_assemblies/fastp/Lottia_filosa/${SAMPLE}_trimmed_R1.fastq.gz"
R2="/scratch/sofiorellana/eastern_pacific/genome_assemblies/fastp/Lottia_filosa/${SAMPLE}_trimmed_R2.fastq.gz"

# Running spades
spades.py --isolate -1 ${R1} -2 ${R2} -o ${SAMPLE} --thread 16

# Move the output directory to SPAdes folder
mv /scratch/sofiorellana/eastern_pacific/genome_assemblies/${SAMPLE} /scratch/sofiorellana/eastern_pacific/genome_assemblies/SPAdes

