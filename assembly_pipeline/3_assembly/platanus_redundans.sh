# !/bin/bash

## Assembly with Platanus + redundans
## Tauana Cunha, July 2026

# Edit the file paths and sample name below for your specific files

source /home/tauanajc/miniconda3/etc/profile.d/conda.sh
conda activate illuminagenomes

# Move to scratch project
cd /scratch/tauanajc/eastern_pacific/genome_assemblies

# EDIT THESE LINES FOR YOUR SAMPLE:
SP="Vasula_melones"
ID="Vasula-melones-USNM1664821"
THREADS=32
MEM=700

R1_GZ="fastp/${SP}/${ID}_trimmed_R1.fastq.gz"
R2_GZ="fastp/${SP}/${ID}_trimmed_R2.fastq.gz"

WORKDIR="platanus_tuned/${ID}"
mkdir -p "$WORKDIR" decompressed_reads
R1="decompressed_reads/${ID}_trimmed_R1.fastq"
R2="decompressed_reads/${ID}_trimmed_R2.fastq"

echo "=== [$(date)] ${SP}: checking for cached decompressed reads ==="
if [ ! -f "$R1" ]; then echo "no cached copy, decompressing R1..."; zcat "$R1_GZ" > "$R1"; else echo "reusing cached $R1"; fi
if [ ! -f "$R2" ]; then echo "no cached copy, decompressing R2..."; zcat "$R2_GZ" > "$R2"; else echo "reusing cached $R2"; fi

# Running Platanus assembly 
echo "=== [$(date)] ${SP}: platanus assemble (tuned -u 0.05) ==="
platanus assemble -o "${WORKDIR}/${ID}_tuned" -f "$R1" "$R2" \
  -u 0.05 -t $THREADS -m $MEM -tmp "$WORKDIR" \
  2>&1 | tee "platanus_assemble_${SP}_tuned.log"

CONTIGS="${WORKDIR}/${ID}_tuned_contig.fa"
if [ ! -f "$CONTIGS" ]; then
  echo "[$(date)] ${SP}: platanus assemble FAILED (no contig.fa), stopping"
  exit 1
fi

# Running redundans on Platanus assembly
echo "=== [$(date)] ${SP}: redundans on tuned Platanus contigs ==="
OUT="redundans/${ID}_platanus_tuned_redundans"
redundans.py -v -i "$R1_GZ" "$R2_GZ" -f "$CONTIGS" \
  -o "$OUT" -t $THREADS --identity 0.80 --overlap 0.66 --minLength 200 \
  2>&1 | tee "redundans_${SP}_platanus_tuned.log"

FINAL="${OUT}/scaffolds.filled.fa"
if [ ! -f "$FINAL" ]; then
  echo "[$(date)] ${SP}: redundans FAILED (no scaffolds.filled.fa), stopping"
  exit 1
fi

echo "=== [$(date)] ${SP}: BUSCO ==="
busco -i "$FINAL" -o "${ID}_platanus_tuned_redundans_busco" -m genome -l metazoa_odb10 \
  -c $THREADS --out_path busco/ -f \
  2>&1 | tee "busco_${SP}_platanus_tuned.log"

echo "=== [$(date)] ${SP}: QUAST (lite, no read mapping -- comparison run, see CLAUDE.md convention) ==="
quast.py "$FINAL" -o "quast/${ID}_platanus_tuned_redundans_QUAST" -t $THREADS \
  2>&1 | tee "quast_${SP}_platanus_tuned.log"

echo "=== [$(date)] ${SP}: tuned-Platanus pipeline complete ==="
echo "Final assembly: ${FINAL}"