#!/bin/bash

## GenomeScope2 genome-size / heterozygosity baseline for all 10 species
## Tauana Cunha, July 2026

# Edit the file paths and sample name below for your specific files

set -euo pipefail

# Activate conda environment
source /home/tauanajc/miniconda3/etc/profile.d/conda.sh
conda activate illuminagenomes

# Move to scratch project
JELLYFISH_DIR=/scratch/sofiorellana/eastern_pacific/genome_assemblies/jellyfish

# Output directory for GenomeScope2 results
OUT_DIR=/scratch/tauanajc/eastern_pacific/genome_assemblies/genomescope

# Declare an associative array mapping species names to sample IDs
declare -A SAMPLES=(
  [Acanthais_brevidentata]=Acanthais-brevidentata-USNM1664731
  [Crepidula_incurva]=Crepidula-incurva-USNM1664625
  [Diodora_alta]=Diodora-alta-USNM1665289
  [Fissurella_virescens]=Fissurella-virescens-USNM1665335
  [Lottia_filosa]=Lottia-filosa-USNM1665118
  [Nerita_funiculata]=Nerita-funiculata-USNM1665022
  [Scurria_stipulata]=Scurria-stipulata-USNM1665203
  [Siphonaria_palmata]=Siphonaria-palmata-USNM1664926
  [Tegula_picta]=Tegula-picta-USNM1665412
  [Vasula_melones]=Vasula-melones-USNM1664821
)

# Loop through each species and run GenomeScope2
for sp in "${!SAMPLES[@]}"; do
  id=${SAMPLES[$sp]}
  histo="${JELLYFISH_DIR}/${sp}/out21kmer-${id}.histo"
  outdir="${OUT_DIR}/${sp}"
  mkdir -p "$outdir"
  echo "=== GenomeScope2: ${sp} ==="
  genomescope2 -i "$histo" -o "$outdir" -k 21 -p 2 -n "${sp}" \
    2>&1 | tee "${outdir}/genomescope2.log"
done

echo "=== All 10 species done ==="