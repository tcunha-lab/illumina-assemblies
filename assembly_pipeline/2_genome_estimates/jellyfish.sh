#!/bin/bash

## Estimating genome size with Jellyfish
## Sofia Orellana, September 2025

# Edit the file paths and sample name below for your specific files

# Activate conda environment
source /home/sofiorellana/miniconda3/etc/profile.d/conda.sh
conda activate illuminagenomes

# Move to scratch project
cd /scratch/sofiorellana/eastern_pacific/genome_assemblies

# EDIT THESE LINES FOR YOUR SAMPLE:
SAMPLE="Acanthais-brevidentata-USNM1664731"

# Running Jellyfish (counting k-mers)
ls fastp/Acanthais_brevidentata/${SAMPLE}_trimmed_R*.fastq.gz | xargs -n 1 echo zcat > generators
jellyfish count -C -s 2G -t 4 --disk -m 21 -Q 5 -o out21kmer.jf -g generators -G 4

# Make histogram
jellyfish histo -t 8 out21kmer.jf > out21kmer-${SAMPLE}.histo

# Output files to jellyfish directory
mv /scratch/sofiorellana/eastern_pacific/genome_assemblies/out21kmer.jf /scratch/sofiorellana/eastern_pacific/genome_assemblies/jellyfish
mv /scratch/sofiorellana/eastern_pacific/genome_assemblies/out21kmer-${SAMPLE}.histo /scratch/sofiorellana/eastern_pacific/genome_assemblies/jellyfish