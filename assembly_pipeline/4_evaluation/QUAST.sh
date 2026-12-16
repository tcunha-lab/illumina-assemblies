
## Assessing Genome Assemblies Quality with QUAST
## Sofia Orellana, January 2026

## Edit the file paths and sample name below for your specific files

# Activate conda environment
source /home/sofiorellana/miniconda3/etc/profile.d/conda.sh
conda activate quast

# Move to scratch project
cd /scratch/sofiorellana/eastern_pacific/genome_assemblies

# EDIT THESE LINES FOR YOUR SAMPLE:
SAMPLE="/scratch/sofiorellana/eastern_pacific/genome_assemblies/redundans/Diodora_alta_redundans/scaffolds.filled.fa"
R1="/scratch/sofiorellana/eastern_pacific/genome_assemblies/fastp/Diodora_alta/Diodora-alta-USNM1665289_trimmed_R1.fastq.gz"
R2="/scratch/sofiorellana/eastern_pacific/genome_assemblies/fastp/Diodora_alta/Diodora-alta-USNM1665289_trimmed_R2.fastq.gz"
OUT="Diodora_alta__redundans_QUAST"

# Running BUSCO 
quast.py ${SAMPLE} \
	-1 ${R1} \
	-2 ${R2} \
	-o ${OUT}

# Moving QUAST output to QUAST folder
mv /scratch/sofiorellana/eastern_pacific/genome_assemblies/${OUT} /scratch/sofiorellana/eastern_pacific/genome_assemblies/QUAST
