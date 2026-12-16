#!/bin/bash

## Assessing Genome Assemblies Quality with BUSCO
## Sofia Orellana, January 2026

## Edit the file paths and sample name below for your specific files

# Activate conda environment
source /home/sofiorellana/miniconda3/etc/profile.d/conda.sh
conda activate BUSCOs

# Move to scratch project
cd /scratch/sofiorellana/eastern_pacific/genome_assemblies

# EDIT THESE LINES FOR YOUR SAMPLE:
SAMPLE="/scratch/sofiorellana/eastern_pacific/genome_assemblies/redundans/Diodora_alta_redundans/scaffolds.filled.fa"
OUT="Diodora_alta_redundans_busco"

# Running BUSCO
echo "Starting BUSCO analysis"
busco -i ${SAMPLE} -o ${OUT} -m genome -l metazoa_odb10 -c 4
echo "BUSCO completed"