#!/bin/bash

## MEGAHIT assembly
## Tauana Cunha, July 2026

## Edit the file paths and sample name below for your specific files

set -euo pipefail

# Activate conda environment
source /home/tauanajc/miniconda3/etc/profile.d/conda.sh
conda activate illuminagenomes

# Move to scratch project
cd /scratch/tauanajc/eastern_pacific/genome_assemblies

# EDIT THESE LINES FOR YOUR SAMPLE:
SP="Vasula_melones"
ID="Vasula-melones-USNM1664821"
R1="fastp/${SP}/${ID}_trimmed_R1.fastq.gz"
R2="fastp/${SP}/${ID}_trimmed_R2.fastq.gz"
OUT="megahit/${ID}"

# Running MEGAHIT
megahit -1 "$R1" -2 "$R2" \
  -o "$OUT" \
  -t 64 \
  -m 0.85 \
  --min-contig-len 200 \
  2>&1 | tee "megahit_${SP}.log"

echo "=== MEGAHIT ${SP} complete ==="
echo "Contigs: ${OUT}/final.contigs.fa"