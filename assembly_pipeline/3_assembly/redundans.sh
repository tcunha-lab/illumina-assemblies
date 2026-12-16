#!/bin/bash

## Redundans reduction/scaffolding/gap-closing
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
CONTIGS="megahit/${ID}/final.contigs.fa"
OUT="redundans/${ID}_megahit_redundans"

# Running redundans
redundans.py -v \
  -i "$R1" "$R2" \
  -f "$CONTIGS" \
  -o "$OUT" \
  -t 64 \
  --identity 0.80 \
  --overlap 0.66 \
  --minLength 200 \
  2>&1 | tee "redundans_${SP}_megahit.log"

echo "=== redundans (MEGAHIT contigs) ${SP} complete ==="
echo "Final assembly: ${OUT}/scaffolds.filled.fa"